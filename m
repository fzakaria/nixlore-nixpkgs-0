From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.modal: init at 1.3.5
Date: Sat, 07 Mar 2026 21:11:55 +0000
Message-ID: <493089.rc2900557954@nixpkgs.nixlore.dev>
In-Reply-To: <493089.patch.81de696839d7@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev> <493089.patch.81de696839d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089#discussion_r2900557954
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/modal/default.nix b/pkgs/development/python-modules/modal/default.nix
> @@ -0,0 +1,135 @@
> [...]
> +  six,
> +  synchronicity,
> +  toml,
> +  typer,
> +  types-toml,
> +  watchfiles,
> +}:
> +

```suggestion
let
  types-certifi = buildPythonPackage rec {
    pname = "types-certifi";
    version = "2021.10.8.3";
    pyproject = true;
    src = fetchPypi {
      inherit pname version;
      hash = "sha256-cs93mNFlvAt24cEN0eowl8cGPELCHWZFI7ko6ItVSk8=";
    };
    build-system = [ setuptools ];
  };
in

```
