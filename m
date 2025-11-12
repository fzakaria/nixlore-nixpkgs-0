From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.orjson: fix build for riscv64
Date: Wed, 12 Nov 2025 07:01:57 +0000
Message-ID: <454437.rc2517142738@nixpkgs.nixlore.dev>
In-Reply-To: <454437.patch.69831a46c7f5@nixpkgs.nixlore.dev>
References: <454437@nixpkgs.nixlore.dev> <454437.patch.69831a46c7f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454437#discussion_r2517142738
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orjson/default.nix b/pkgs/development/python-modules/orjson/default.nix
> @@ -4,6 +4,7 @@
>    buildPythonPackage,
>    fetchFromGitHub,
>    pythonOlder,
> +  fetchpatch2,

```suggestion
```
