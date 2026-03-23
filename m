From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] python3Packages.jax: 0.8.2 -> 0.9.2
Date: Mon, 23 Mar 2026 18:01:59 +0000
Message-ID: <482118.rc2976683434@nixpkgs.nixlore.dev>
In-Reply-To: <482118.rc2976494040@nixpkgs.nixlore.dev>
References: <482118@nixpkgs.nixlore.dev> <482118.rc2976494040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482118#discussion_r2976683434
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blackjax/default.nix b/pkgs/development/python-modules/blackjax/default.nix
> @@ -15,19 +15,20 @@
> [...]
>    # checks
> +  chex,
>    pytestCheckHook,
>    pytest-xdist,
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {

It has a better behavior regarding overriding.
You can get more details here: https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138814370.
