From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lsfg-vk{-ui}: init at 1.0.0
Date: Thu, 31 Jul 2025 01:11:46 +0000
Message-ID: <429715.rc2244140218@nixpkgs.nixlore.dev>
In-Reply-To: <429715.rc2244120390@nixpkgs.nixlore.dev>
References: <429715@nixpkgs.nixlore.dev> <429715.rc2244120390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429715#discussion_r2244140218
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsfg-vk/package.nix b/pkgs/by-name/ls/lsfg-vk/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +llvmPackages.stdenv.mkDerivation {
> +  pname = "lsfg-vk";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "PancakeTAS";
> +    repo = "lsfg-vk";
> +    rev = "7113d7d02da9fc9df5cb3b03230d1f7de86f7056";

> should I use finalAttrs or a let block to get the tag in scope? This won't work as is

I personally prefer the `finalAttrs` pattern, but that is up to you and your preference, see: https://github.com/NixOS/nixpkgs/issues/315337
