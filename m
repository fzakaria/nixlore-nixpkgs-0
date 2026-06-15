From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_transmission=5F4-gtk:_bump_build_dep_GTK3?= =?utf-8?q?=E2=86=92GTK4?=
Date: Mon, 15 Jun 2026 12:30:03 +0000
Message-ID: <530986.rc3413436069@nixpkgs.nixlore.dev>
In-Reply-To: <530986.rc3410356496@nixpkgs.nixlore.dev>
References: <530986@nixpkgs.nixlore.dev> <530986.rc3410356496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530986#discussion_r3413436069
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/transmission_4/package.nix b/pkgs/by-name/tr/transmission_4/package.nix
> @@ -25,10 +25,13 @@
>    libnatpmp,
>    # Build options
>    enableGTK3 ? false,

Done.

Should we apply the same logic and drop the `-qt5` variant? (since the `-qt6` is also available).

(I would do that in a subsequent PR, though).

(@nyanloutre @SuperSandro2000 @haansn08)
