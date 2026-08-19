From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.monty: 2025.3.3 -> 2026.7.16
Date: Wed, 19 Aug 2026 07:18:40 +0000
Message-ID: <554003.rc3810856115@nixpkgs.nixlore.dev>
In-Reply-To: <554003.patch.5966a2c06bc9@nixpkgs.nixlore.dev>
References: <554003@nixpkgs.nixlore.dev> <554003.patch.5966a2c06bc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554003#discussion_r3810856115
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/monty/default.nix b/pkgs/development/python-modules/monty/default.nix
> @@ -9,42 +9,47 @@
> [...]
>    # tests
> -  ipython,
> -  numpy,
>    pytestCheckHook,
> +  pytest-benchmark,
>  }:
>  
>  buildPythonPackage rec {

```suggestion
buildPythonPackage (finalAttrs: {
```
If you don't mind
