From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuna-profiler: init at 0.5.11
Date: Wed, 24 Sep 2025 11:14:57 +0000
Message-ID: <445755.rc2375421864@nixpkgs.nixlore.dev>
In-Reply-To: <445755.r3262363674@nixpkgs.nixlore.dev>
References: <445755@nixpkgs.nixlore.dev> <445755.r3262363674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445755#discussion_r2375421864
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tuna/default.nix b/pkgs/development/python-modules/tuna/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    flit-core
> +    setuptools
> +  ];
> +
> +  propagatedBuildInputs = [
> +    rich

```suggestion
```
https://github.com/nschloe/tuna/blob/v0.5.11/setup.cfg#L36
