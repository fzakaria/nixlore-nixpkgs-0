From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] leanPackages.lean4: 4.29.0 -> 4.30.0
Date: Fri, 24 Apr 2026 13:59:40 +0000
Message-ID: <511524.rc3138179810@nixpkgs.nixlore.dev>
In-Reply-To: <511524.rc3137716550@nixpkgs.nixlore.dev>
References: <511524@nixpkgs.nixlore.dev> <511524.rc3137716550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524#discussion_r3138179810
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lean-modules/Qq/default.nix b/pkgs/development/lean-modules/Qq/default.nix
> @@ -6,12 +7,12 @@
>  
>  buildLakePackage {
>    pname = "lean4-Qq";
> -  version = "4.29.0";
> +  version = "0-unstable-2026-03-28";

Done, update script now uses `git describe` to find the ancestor release tag.
