From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bloodhound-ce-python: init at 1.8.0
Date: Thu, 25 Sep 2025 05:39:17 +0000
Message-ID: <445823.rc2377792613@nixpkgs.nixlore.dev>
In-Reply-To: <445823.patch.eff98bfcd1d1@nixpkgs.nixlore.dev>
References: <445823@nixpkgs.nixlore.dev> <445823.patch.eff98bfcd1d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445823#discussion_r2377792613
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bloodhound-ce-py/default.nix b/pkgs/development/python-modules/bloodhound-ce-py/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "bloodhound_ce";
> +    hash = "sha256-9mPWGB4qGrjenVeUgBFmLipHiA2MrKm4U2mn767ROnA=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools ];

```suggestion
  build-system = [ setuptools ];
```
