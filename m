From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] markitdown: refactor dependencies
Date: Thu, 28 May 2026 18:04:03 +0000
Message-ID: <522839.rc3319774066@nixpkgs.nixlore.dev>
In-Reply-To: <522839.patch.85b5648a1844@nixpkgs.nixlore.dev>
References: <522839@nixpkgs.nixlore.dev> <522839.patch.85b5648a1844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522839#discussion_r3319774066
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alpaca/package.nix b/pkgs/by-name/al/alpaca/package.nix
> @@ -84,11 +84,16 @@ pythonPackages.buildPythonApplication rec {
>        matplotlib
>        openai
>        markitdown
> +      pandas

Could you remove `pandas`? It used to be needed for `xlsx` files, but alpaca removed support for it.
