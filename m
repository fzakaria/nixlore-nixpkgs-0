From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.alphaess: ini at 0.7.3
Date: Sat, 07 Mar 2026 18:11:36 +0000
Message-ID: <476619.rc2900173352@nixpkgs.nixlore.dev>
In-Reply-To: <476619.patch.18f3e8008fed@nixpkgs.nixlore.dev>
References: <476619@nixpkgs.nixlore.dev> <476619.patch.18f3e8008fed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476619#discussion_r2900173352
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/alphaessopenapi/default.nix b/pkgs/development/python-modules/alphaessopenapi/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  fetchFromGitHub,
> +  lib,
> +  setuptools,
> +  aiohttp,
> +  voluptuous,
> +}:
> +buildPythonPackage rec {
> +  pname = "alphaessopenapi";

```suggestion
  pname = "alphaess";
```
