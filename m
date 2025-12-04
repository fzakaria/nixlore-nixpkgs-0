From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.bcrypt: 4.3.0 -> 5.0.0, adopt
Date: Thu, 04 Dec 2025 06:14:18 +0000
Message-ID: <447841.rc2587714747@nixpkgs.nixlore.dev>
In-Reply-To: <447841.rc2587699509@nixpkgs.nixlore.dev>
References: <447841@nixpkgs.nixlore.dev> <447841.rc2587699509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447841#discussion_r2587714747
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bcrypt/default.nix b/pkgs/development/python-modules/bcrypt/default.nix
> @@ -39,20 +36,20 @@ buildPythonPackage rec {
> [...]
> +    hash = "sha256-hYMJlwxnXA0ZOJiyZ8rDp9govVcc1SGkDfqUVngnUPQ=";
>    };
>  
> -  nativeBuildInputs = [
> +  build-system = [
>      setuptools
> -    setuptoolsRustBuildHook
> +    setuptools-rust

fixed via https://github.com/NixOS/nixpkgs/pull/467741
