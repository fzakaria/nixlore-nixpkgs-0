From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crossplane: migrate to pyproject
Date: Sat, 01 Aug 2026 21:49:32 +0000
Message-ID: <522354.rc3696730033@nixpkgs.nixlore.dev>
In-Reply-To: <522354.rc3696619620@nixpkgs.nixlore.dev>
References: <522354@nixpkgs.nixlore.dev> <522354.rc3696619620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522354#discussion_r3696730033
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crossplane/default.nix b/pkgs/development/python-modules/crossplane/default.nix
> @@ -3,20 +3,23 @@
> [...]
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "crossplane";
>    version = "0.5.8";
> -  format = "setuptools";
> +  pyproject = true;

I have many of them open that do not have it :sweat_smile:
