From: "dmadisetti" <dmadisetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.marimo: 0.15.2 -> 0.19.5
Date: Tue, 28 Oct 2025 21:10:24 +0000
Message-ID: <443053.rc2471046984@nixpkgs.nixlore.dev>
In-Reply-To: <443053.rc2452370921@nixpkgs.nixlore.dev>
References: <443053@nixpkgs.nixlore.dev> <443053.rc2452370921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443053#discussion_r2471046984
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marimo/default.nix b/pkgs/development/python-modules/marimo/default.nix
> @@ -31,15 +35,27 @@
>    versionCheckHook,
>  }:
>  
> +let
> +  msgspec-m = msgspec.overridePythonAttrs (old: {

marimo is happy to cede long term support. It has a 0 build tool requirement policy- so the branch is there to create 3.14 wheels. The alternative is patching the pyproject, which seems reasonable and maybe better
