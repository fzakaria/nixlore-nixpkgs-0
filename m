From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qrcodegen: init at 1.8.0
Date: Sat, 16 Aug 2025 16:50:27 +0000
Message-ID: <432987.rc2280504018@nixpkgs.nixlore.dev>
In-Reply-To: <432987.patch.38e97881b023@nixpkgs.nixlore.dev>
References: <432987@nixpkgs.nixlore.dev> <432987.patch.38e97881b023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432987#discussion_r2280504018
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qrcodegen/default.nix b/pkgs/development/python-modules/qrcodegen/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    inherit (qrcodegen.meta)
> +      description
> +      homepage
> +      license
> +      maintainers
> +      platforms
> +      ;
> +  };

```suggestion
  inherit (qrcodegen) meta;
```
we porbably want to have everything
