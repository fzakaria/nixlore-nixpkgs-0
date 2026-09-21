From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.infrahub-sdk: init at 1.23.1
Date: Mon, 21 Sep 2026 20:27:03 +0000
Message-ID: <558131.rc4066131370@nixpkgs.nixlore.dev>
In-Reply-To: <558131.patch.2ab7dba43d7d@nixpkgs.nixlore.dev>
References: <558131@nixpkgs.nixlore.dev> <558131.patch.2ab7dba43d7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558131#discussion_r4066131370
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/infrahub-sdk/default.nix b/pkgs/development/python-modules/infrahub-sdk/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  whenever,
> +  netutils,
> +  tomli,
> +}:
> +buildPythonPackage (finalAttrs: {
> +  pname = "infrahub-sdk";
> +  version = "1.23.1";
> +  pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
