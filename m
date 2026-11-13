From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nvbroadcast: init at 1.5.2
Date: Fri, 13 Nov 2026 17:13:53 +0000
Message-ID: <538136.rc4566364660@nixpkgs.nixlore.dev>
In-Reply-To: <538136.patch.7b662b090e64@nixpkgs.nixlore.dev>
References: <538136@nixpkgs.nixlore.dev> <538136.patch.7b662b090e64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538136#discussion_r4566364660
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvbroadcast/package.nix b/pkgs/by-name/nv/nvbroadcast/package.nix
> @@ -0,0 +1,332 @@
> [...]
> +      mkdir dist
> +      cp "$src" "dist/onnxruntime-${version}-cp313-cp313-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl"
> +    '';
> +    meta = oldAttrs.meta // {
> +      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +      platforms = [ "x86_64-linux" ];
> +    };
> +  });

or like this
