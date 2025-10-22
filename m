From: "erooke" <erooke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.marimo: 0.15.2 -> 0.19.5
Date: Wed, 22 Oct 2025 14:47:42 +0000
Message-ID: <443053.rc2452370921@nixpkgs.nixlore.dev>
In-Reply-To: <443053.r3366167454@nixpkgs.nixlore.dev>
References: <443053@nixpkgs.nixlore.dev> <443053.r3366167454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443053#discussion_r2452370921
X-GitHub-Login: erooke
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

Does it make sense to add this as a new package? I don't know if anyone else besides marimo depends on it but that seems to be the goal of the fork.
