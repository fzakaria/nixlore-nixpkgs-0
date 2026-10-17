From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] treewide: remove redundant structuredAttrs/strictDeps from Python packages
Date: Sat, 17 Oct 2026 20:28:16 +0000
Message-ID: <575230.rc4304367822@nixpkgs.nixlore.dev>
In-Reply-To: <575230.patch.d55998713416@nixpkgs.nixlore.dev>
References: <575230@nixpkgs.nixlore.dev> <575230.patch.d55998713416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575230#discussion_r4304367822
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jiter/default.nix b/pkgs/development/python-modules/jiter/default.nix
> @@ -9,16 +9,15 @@
>    nix-update-script,
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {

This seems fine, but kinda out-of-scope for this PR?
