From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pihole: 6.1.4 -> 6.4
Date: Thu, 19 Mar 2026 12:15:44 +0000
Message-ID: <498231.rc2959656295@nixpkgs.nixlore.dev>
In-Reply-To: <498231.patch.76a8a4c9e3d7@nixpkgs.nixlore.dev>
References: <498231@nixpkgs.nixlore.dev> <498231.patch.76a8a4c9e3d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498231#discussion_r2959656295
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pihole/0001-Remove-sudo.patch b/pkgs/by-name/pi/pihole/0001-Remove-sudo.patch
> @@ -1,32 +1,20 @@
> [...]
> -Date: Sat, 6 Sep 2025 17:51:48 +0100
> -Subject: [PATCH 1/2] Remove sudo
> -
> -Rely on polkit and sensible permissions
> ----
> - pihole | 8 --------
> - 1 file changed, 8 deletions(-)
> -

Usually we would preserve this kind of attribution. You can apply the patch to the pi-hole tree and then use `git format-patch` to export it again as a patch with full commit info.
