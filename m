From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcl-language-server: bump to 68b4062 to fix build with Rust 1.89
Date: Sat, 01 Nov 2025 15:19:49 +0000
Message-ID: <455776.rc2483763609@nixpkgs.nixlore.dev>
In-Reply-To: <455776.patch.8f256b816e8e@nixpkgs.nixlore.dev>
References: <455776@nixpkgs.nixlore.dev> <455776.patch.8f256b816e8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455776#discussion_r2483763609
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kcl-language-server/package.nix b/pkgs/by-name/kc/kcl-language-server/package.nix
> @@ -9,18 +9,18 @@
> [...]
> +  version = "0.11.2.68b4062";
>  
>    src = fetchFromGitHub {
>      owner = "kcl-lang";
>      repo = "kcl";
> -    rev = "v${version}";
> -    hash = "sha256-6XDLxTpgENhP7F51kicAJB7BNMtX4cONKJApAhqgdno=";
> +    rev = "68b4062";

Please use a full hash - otherwise we risk hash collisions when upstream suddenly has another commit that starts the same way.
