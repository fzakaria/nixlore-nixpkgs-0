From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Wed, 15 Oct 2025 19:19:50 +0000
Message-ID: <452275.rc2433691162@nixpkgs.nixlore.dev>
In-Reply-To: <452275.rc2433655281@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev> <452275.rc2433655281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#discussion_r2433691162
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
> @@ -1,67 +1,91 @@
> [...]
> +  runCommand,
>  }:
>  
> -rustPlatform.buildRustPackage (final: {
> -  pname = "helix";
> -  version = "25.07.1";
> +rustPlatform.buildRustPackage (
> +  final:

Yeah I also prefer `finalAttrs`, will change it.
