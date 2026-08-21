From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ipykernel: 7.1.0 -> 7.3.0
Date: Fri, 21 Aug 2026 06:51:24 +0000
Message-ID: <553922.rc3827992484@nixpkgs.nixlore.dev>
In-Reply-To: <553922.patch.11dca7aed096@nixpkgs.nixlore.dev>
References: <553922@nixpkgs.nixlore.dev> <553922.patch.11dca7aed096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553922#discussion_r3827992484
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nest-asyncio2/default.nix b/pkgs/development/python-modules/nest-asyncio2/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  setuptools,
> +  setuptools-scm,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "nest-asyncio2";
> +  version = "1.7.2";
> +  pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
