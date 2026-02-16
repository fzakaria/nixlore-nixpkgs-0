From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rpi-lgpio: init at 0.6
Date: Mon, 16 Feb 2026 09:38:38 +0000
Message-ID: <490783.rc2811493738@nixpkgs.nixlore.dev>
In-Reply-To: <490783.patch.ba50481881b4@nixpkgs.nixlore.dev>
References: <490783@nixpkgs.nixlore.dev> <490783.patch.ba50481881b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490783#discussion_r2811493738
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rpi-lgpio/default.nix b/pkgs/development/python-modules/rpi-lgpio/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    hash = "sha256-Fmj03O4nWsu02uXhT67KyIN/OvDSiJrx91HhgyldJmk=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools ];
> +
> +  propagatedBuildInputs = [ lgpio ];
> +
> +  # Tests disable because they do a platform check which requires running on a

```suggestion
  # Tests do a platform check which requires running on a Raspberry Pi
```
