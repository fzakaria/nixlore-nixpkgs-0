From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.pyrate-limiter_2: init at 2.10.0
Date: Sun, 08 Feb 2026 19:56:16 +0000
Message-ID: <488243.rc2779763004@nixpkgs.nixlore.dev>
In-Reply-To: <488243.patch.4731e2e2734c@nixpkgs.nixlore.dev>
References: <488243@nixpkgs.nixlore.dev> <488243.patch.4731e2e2734c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488243#discussion_r2779763004
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrate-limiter_2/default.nix b/pkgs/development/python-modules/pyrate-limiter_2/default.nix
> @@ -0,0 +1,36 @@
> +{
> +  lib,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  poetry-core,
> +}:
> +
> +buildPythonPackage rec {

```suggestion
buildPythonPackage (finalAttrs: {
```
