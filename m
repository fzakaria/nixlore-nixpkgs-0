From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linphonePackages.linphone-desktop: 6.2.0 -> 6.2.4, build against OpenSSL instead of mbedtls
Date: Sat, 14 Nov 2026 20:13:42 +0000
Message-ID: <587260.rc4575474387@nixpkgs.nixlore.dev>
In-Reply-To: <587260.rc4555813811@nixpkgs.nixlore.dev>
References: <587260@nixpkgs.nixlore.dev> <587260.rc4555813811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587260#discussion_r4575474387
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/record-in-wav-format.patch b/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/record-in-wav-format.patch

It does work for me; Linphone drops the recordings in `~/Documents/linphone/captures`

Historically it would try and record in `mp4` for some reason, and always fail. This patch made it not do that. Whether it's still necessary, I'm not sure.
