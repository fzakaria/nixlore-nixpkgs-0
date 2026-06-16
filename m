From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pingouin: init at 0.6.1
Date: Tue, 16 Jun 2026 09:31:18 +0000
Message-ID: <528779.rc3419589686@nixpkgs.nixlore.dev>
In-Reply-To: <528779.patch.45873f101e90@nixpkgs.nixlore.dev>
References: <528779@nixpkgs.nixlore.dev> <528779.patch.45873f101e90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528779#discussion_r3419589686
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas-flavor/default.nix b/pkgs/development/python-modules/pandas-flavor/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-c1pHH8vQOl1qicJJCVGuQoPbJp9uK03KDVr+rJWByhY=";
> +  };
> +
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [
> +    setuptools

Same, could be these are needed for `build-system`. See updated `python.section.md` please.
