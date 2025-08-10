From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ebudspy: init at 0.0.17
Date: Sun, 10 Aug 2025 13:05:44 +0000
Message-ID: <432435.rc2265277099@nixpkgs.nixlore.dev>
In-Reply-To: <432435.patch.1fb3026f0aa4@nixpkgs.nixlore.dev>
References: <432435@nixpkgs.nixlore.dev> <432435.patch.1fb3026f0aa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432435#discussion_r2265277099
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ebusdpy/default.nix b/pkgs/development/python-modules/ebusdpy/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  buildPythonPackage,
> +  fetchPypi,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "ebusdpy";
> +  version = "0.0.17";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```

and `build-system = [ setuptools ]`.
