From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma_7, prisma-engines_7: 7.10.0 -> 7.10.1
Date: Wed, 28 Oct 2026 17:42:44 +0000
Message-ID: <579739.rc4404048296@nixpkgs.nixlore.dev>
In-Reply-To: <579739.patch.bad117e49215@nixpkgs.nixlore.dev>
References: <579739@nixpkgs.nixlore.dev> <579739.patch.bad117e49215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579739#discussion_r4404048296
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prisma_7/package.nix b/pkgs/by-name/pr/prisma_7/package.nix
> @@ -15,13 +15,13 @@
> [...]
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "prisma_7";
> -  version = "7.10.0";
> +  version = "7.10.1";
>  
>    src = fetchFromGitHub {
>      owner = "prisma";
>      repo = "prisma";

Repo renamed to `orm`.
