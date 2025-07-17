From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{21: init from 21.1.0-rc1,git: 21.0.0-unstable-2025-07-12 -> 22.0.0-unstable-2025-07-17}
Date: Thu, 17 Jul 2025 15:43:58 +0000
Message-ID: <426014.rc2213703862@nixpkgs.nixlore.dev>
In-Reply-To: <426014.patch.a041bf2656ee@nixpkgs.nixlore.dev>
References: <426014@nixpkgs.nixlore.dev> <426014.patch.a041bf2656ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426014#discussion_r2213703862
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
> @@ -56,8 +61,7 @@ let
>          releaseInfo
>          ;
>        inherit (releaseInfo) release_version;
> -      attrName =
> -        args.name or (if (gitRelease != null) then "git" else lib.versions.major release_version);

This change took me a few minutes to understand. Would be good to have a short explanation in the commit message.
