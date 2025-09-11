From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mkdocs-macros-plugin: 1.0.5 -> 1.3.9
Date: Thu, 11 Sep 2025 02:25:35 +0000
Message-ID: <439723.rc2338344437@nixpkgs.nixlore.dev>
In-Reply-To: <439723.patch.c8757324a48e@nixpkgs.nixlore.dev>
References: <439723@nixpkgs.nixlore.dev> <439723.patch.c8757324a48e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439723#discussion_r2338344437
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/super-collections/default.nix b/pkgs/development/python-modules/super-collections/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    hash = "sha256-6Pvw+xJl9p8pKvVJL5Pt5fsuW7wgk/rbNGdnl87velw=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  nativeBuildInputs = [

```suggestion
  nativeCheckInputs = [
```
and this is usually lower than `dependencies`.
