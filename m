From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.typed-argparse: init at 0.3.1-unstable-2025-05-09
Date: Tue, 12 Aug 2025 07:39:07 +0000
Message-ID: <432796.rc2268963114@nixpkgs.nixlore.dev>
In-Reply-To: <432796.patch.70d2779bdb96@nixpkgs.nixlore.dev>
References: <432796@nixpkgs.nixlore.dev> <432796.patch.70d2779bdb96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432796#discussion_r2268963114
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typed-argparse/default.nix b/pkgs/development/python-modules/typed-argparse/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "typed-argparse";
> +  version = "0.3.1";
> +
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    pname = name;

You leftover that when changing to pname :eyes: 
```suggestion
    inherit pname;
```
