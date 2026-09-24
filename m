From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hostapd,wpa_supplicant: 2.11 -> 2.12
Date: Thu, 24 Sep 2026 06:30:13 +0000
Message-ID: <561106.c5808972467@nixpkgs.nixlore.dev>
In-Reply-To: <561106@nixpkgs.nixlore.dev>
References: <561106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561106#issuecomment-5808972467
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That commit is more than 4 years old and, ironically, from a broadcom employee.
The issue has been [reported](http://lists.infradead.org/pipermail/hostap/2024-August/042936.html) on the hostap mailing list and it has been pointed out that the driver never emits the NL80211_CMD_PORT_AUTHORIZED event that the guy who wrote that commit evidently expected.

So... did broadcom really not manage to fix their own fuck up after more than 4 years? Either by fixing the kernel driver or reverting the patch? Looks like it.

@jansol: Use this updated patch for reverting https://gitlab.archlinux.org/archlinux/packaging/packages/wpa_supplicant/-/blob/main/0008-Revert-Mark-authorization-completed-on-driver-indica.patch?ref_type=heads
