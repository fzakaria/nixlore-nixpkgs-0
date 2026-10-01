From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport 26.05] wpa_supplicant: 2.11 -> 2.12, hostapd: apply 2026-1 patches
Date: Thu, 01 Oct 2026 19:41:29 +0000
Message-ID: <567029.c5939175169@nixpkgs.nixlore.dev>
In-Reply-To: <567029@nixpkgs.nixlore.dev>
References: <567029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567029#issuecomment-5939175169
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is, specifically the broadcom auth patch. The hostapd patches are first party so indeed no reason to not use fetchpatch for those.
