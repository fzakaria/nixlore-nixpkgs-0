From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.executorch: fix cuda build
Date: Tue, 28 Apr 2026 22:54:17 +0000
Message-ID: <514420.rc3157687832@nixpkgs.nixlore.dev>
In-Reply-To: <514420.patch.0e6724e0535d@nixpkgs.nixlore.dev>
References: <514420@nixpkgs.nixlore.dev> <514420.patch.0e6724e0535d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514420#discussion_r3157687832
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/executorch/default.nix b/pkgs/development/python-modules/executorch/default.nix
> @@ -116,12 +124,22 @@ buildPythonPackage (finalAttrs: {
>      packaging
>      pyyaml
>      setuptools
> +    torch

What's this for? I thought executorch doesn't depend on libtorch?
