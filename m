From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.suntime: init at 1.4.0, python3Packages.pyopensprinkler: 0.7.19 -> 0.7.22, home-assistant-custom-components.opensprinkler: 1.6.1 -> 2.2.0
Date: Sat, 12 Sep 2026 22:01:01 +0000
Message-ID: <559596.rc3997785448@nixpkgs.nixlore.dev>
In-Reply-To: <559596.patch.bb440a6aefaa@nixpkgs.nixlore.dev>
References: <559596@nixpkgs.nixlore.dev> <559596.patch.bb440a6aefaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559596#discussion_r3997785448
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/suntime/default.nix b/pkgs/development/python-modules/suntime/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  optional-dependencies = {
> +    dev = [
> +      pytest
> +      ruff
> +    ];
> +  };
> +

```suggestion
```
we usually omit dev and test like optional-dependencies
