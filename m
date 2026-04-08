From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.signalrcore: init at 1.0.2
Date: Wed, 08 Apr 2026 18:43:13 +0000
Message-ID: <507764.rc3053456739@nixpkgs.nixlore.dev>
In-Reply-To: <507764.patch.67c6c471d7dc@nixpkgs.nixlore.dev>
References: <507764@nixpkgs.nixlore.dev> <507764.patch.67c6c471d7dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507764#discussion_r3053456739
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/signalrcore/default.nix b/pkgs/development/python-modules/signalrcore/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  # deps
> +  msgpack,
> +
> +  # test deps
> +  requests,
> +}:
> +
> +buildPythonPackage rec {

```suggestion
buildPythonPackage (finalAttrs: {
```
