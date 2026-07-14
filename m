From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nvidia-dlfw-inspect: init at 0.2
Date: Tue, 14 Jul 2026 12:04:06 +0000
Message-ID: <541747.rc3578766757@nixpkgs.nixlore.dev>
In-Reply-To: <541747.patch.2836ccdacca3@nixpkgs.nixlore.dev>
References: <541747@nixpkgs.nixlore.dev> <541747.patch.2836ccdacca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541747#discussion_r3578766757
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nvidia-dlfw-inspect/default.nix b/pkgs/development/python-modules/nvidia-dlfw-inspect/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    repo = "nvidia-dlfw-inspect";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-CYhytl6z/XajR613/N5x3ztNEzI8+HUKfw+9qCKZGJI=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    wheel

```suggestion
```
