From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_transmission=5F4-gtk:_bump_build_dep_GTK3?= =?utf-8?q?=E2=86=92GTK4?=
Date: Mon, 15 Jun 2026 06:48:17 +0000
Message-ID: <530986.rc3411500769@nixpkgs.nixlore.dev>
In-Reply-To: <530986.rc3410356227@nixpkgs.nixlore.dev>
References: <530986@nixpkgs.nixlore.dev> <530986.rc3410356227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530986#discussion_r3411500769
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2189,6 +2189,7 @@ mapAliases {
>    transmission_3-gtk = throw "transmission_3-gtk has been removed in favour of transmission_4-gtk. Note that upgrade caused data loss for some users so backup is recommended (see NixOS 24.11 release notes for details)"; # Added 2025-10-26
>    transmission_3-qt = throw "transmission_3-qt has been removed in favour of transmission_4-qt. Note that upgrade caused data loss for some users so backup is recommended (see NixOS 24.11 release notes for details)"; # Added 2025-10-26
>    transmission_3_noSystemd = throw "transmission_3_noSystemd has been removed in favour of transmission_4. Note that upgrade caused data loss for some users so backup is recommended (see NixOS 24.11 release notes for details)"; # Added 2025-10-26
> +  transmission_4-gtk = transmission_4-gtk3; # Added 2026-06-12

Right, the alias didn't exist before, because the package name was exactly that (`transmission_4-gtk`), but in the first commit of the PR I renamed it to `transmission_4-gtk3` to allow it to coexist peacefully with the `transmission_4-gtk4` in introduced next.
