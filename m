From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fava-investor: init at 1.0.1
Date: Thu, 20 Nov 2025 04:22:12 +0000
Message-ID: <461746.rc2544280562@nixpkgs.nixlore.dev>
In-Reply-To: <461746.patch.b7fed2886267@nixpkgs.nixlore.dev>
References: <461746@nixpkgs.nixlore.dev> <461746.patch.b7fed2886267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461746#discussion_r2544280562
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fava-investor/default.nix b/pkgs/development/python-modules/fava-investor/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    owner = "redstreet";
> +    repo = "fava_investor";
> +    tag = version;
> +    hash = "sha256-WuXbZcia0n9SoiCSB2SkMUjBHsMOA0gCIf9ZEU9pTPA=";
> +  };
> +
> +  build-system = [
> +    hatchling

Looks like the project is using [setup.py](https://github.com/redstreet/fava_investor/blob/1.0.1/setup.py), shouldn't setuptools be used here?
