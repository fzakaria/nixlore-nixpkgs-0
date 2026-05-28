From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.simplicial: init at 1.0.1
Date: Thu, 28 May 2026 21:05:19 +0000
Message-ID: <505130.rc3320652019@nixpkgs.nixlore.dev>
In-Reply-To: <505130.patch.882b21a6999c@nixpkgs.nixlore.dev>
References: <505130@nixpkgs.nixlore.dev> <505130.patch.882b21a6999c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505130#discussion_r3320652019
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simplicial/default.nix b/pkgs/development/python-modules/simplicial/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    repo = "simplicial";
> +    rev = "v${version}";
> +    hash = "sha256-o9YoswTthqW+xMrIrSMscRPnqz9A0EGQMXlbuIZ0OWE=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    wheel

```suggestion
```
that is not required and a long term erorr from nix-init
