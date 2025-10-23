From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.entsoe-apy: init at 0.5.1
Date: Thu, 23 Oct 2025 14:38:15 +0000
Message-ID: <451742.rc2455378767@nixpkgs.nixlore.dev>
In-Reply-To: <451742.rc2453442110@nixpkgs.nixlore.dev>
References: <451742@nixpkgs.nixlore.dev> <451742.rc2453442110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451742#discussion_r2455378767
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xsdata-pydantic/default.nix b/pkgs/development/python-modules/xsdata-pydantic/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    xsdata
> +    pydantic
> +  ];
> +

@SuperSandro2000  I have bumped the version to 0.4.0 and updated the commit history accordingly. I hope that was okay.
