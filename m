From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Sat, 30 May 2026 09:13:42 +0000
Message-ID: <524420.rc3328499535@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.d7431098cac2@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.d7431098cac2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r3328499535
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pelican-panel/package.nix b/pkgs/by-name/pe/pelican-panel/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    repo = "panel";
> +    rev = version;
> +    sha256 = "sha256-apqExVgE3E+hL59oR5BWCfBPisyJ+5weCktGqmp2PRw=";
> +  };
> +
> +  composerVendor = stdenv.mkDerivation {
> +    name = "pelican-panel-vendor";
> +    inherit version src;

```suggestion
    inherit version src;
    __structuredAttrs = true;
```
