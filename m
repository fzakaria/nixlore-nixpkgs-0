From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/ceph: move to by-name
Date: Sat, 25 Oct 2025 19:22:11 +0000
Message-ID: <455186.rc2463004468@nixpkgs.nixlore.dev>
In-Reply-To: <455186.rc2460110281@nixpkgs.nixlore.dev>
References: <455186@nixpkgs.nixlore.dev> <455186.rc2460110281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455186#discussion_r2463004468
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2346,25 +2346,7 @@ with pkgs;
> [...]
> -      # Ceph does not currently build with `fmt_11`; see https://github.com/NixOS/nixpkgs/issues/281027#issuecomment-1899128557
> -      # If we want to switch for that before upstream fixes it, use this patch:
> -      # https://github.com/NixOS/nixpkgs/pull/281858#issuecomment-1899648638
> -      fmt = fmt_9;
> -
> -      # Remove once Ceph supports arrow-cpp >= 20, see:
> -      # * https://tracker.ceph.com/issues/71269
> -      # * https://github.com/NixOS/nixpkgs/issues/406306

My bad, absolutely agree that we should keep them.
I did move the comments for the other two packages but forgot this one it seems.
