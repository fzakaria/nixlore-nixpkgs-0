From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vial: build from source
Date: Thu, 25 Sep 2025 10:54:27 +0000
Message-ID: <445989.rc2378662540@nixpkgs.nixlore.dev>
In-Reply-To: <445989.patch.68a3878b11bb@nixpkgs.nixlore.dev>
References: <445989@nixpkgs.nixlore.dev> <445989.patch.68a3878b11bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445989#discussion_r2378662540
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fbs/default.nix b/pkgs/development/python-modules/fbs/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  rsa,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "fbs";
> +  version = "1.2.7";
> +
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
and use `build-system`.
