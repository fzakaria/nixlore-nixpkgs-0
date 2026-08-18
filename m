From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ipykernel: 7.1.0 -> 7.3.0
Date: Tue, 18 Aug 2026 19:47:05 +0000
Message-ID: <553922.rc3807395875@nixpkgs.nixlore.dev>
In-Reply-To: <553922.patch.11dca7aed096@nixpkgs.nixlore.dev>
References: <553922@nixpkgs.nixlore.dev> <553922.patch.11dca7aed096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553922#discussion_r3807395875
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nest-asyncio2/default.nix b/pkgs/development/python-modules/nest-asyncio2/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-T7jUa4odhJZ1lpJjVmPrqur8ro2Iqccwf4khEb4ArGs=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    setuptools-scm
> +    wheel

```suggestion
```
