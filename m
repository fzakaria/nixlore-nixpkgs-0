From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-chain: un-vendor libz, enable __structuredAttrs
Date: Thu, 08 Oct 2026 20:56:49 +0000
Message-ID: <571546.rc4224052482@nixpkgs.nixlore.dev>
In-Reply-To: <571546.patch.386abe03802b@nixpkgs.nixlore.dev>
References: <571546@nixpkgs.nixlore.dev> <571546.patch.386abe03802b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571546#discussion_r4224052482
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-chain/package.nix b/pkgs/by-name/gi/git-chain/package.nix
> @@ -22,9 +25,16 @@ rustPlatform.buildRustPackage {
>  
>    cargoHash = "sha256-0Ur80eIKQIsM5vyIt+9YpFufHTk97+T+KXoAkJE90Ag=";
>  
> +  env = {
> +    LIBZ_SYS_STATIC = 0;
> +  };

nit `env.KEY`, can be changed later on
