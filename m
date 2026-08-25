From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscadPackages.dotscad: init at 3.3
Date: Tue, 25 Aug 2026 21:10:42 +0000
Message-ID: <555769.rc3857441342@nixpkgs.nixlore.dev>
In-Reply-To: <555769.patch.705ae6fc6281@nixpkgs.nixlore.dev>
References: <555769@nixpkgs.nixlore.dev> <555769.patch.705ae6fc6281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555769#discussion_r3857441342
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/openscad-packages/dotscad/default.nix b/pkgs/development/openscad-packages/dotscad/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +            fi
> +          '';
> +    };
> +  };
> +  meta = {
> +    description = "Reduce the burden of mathematics when playing OpenSCAD";
> +    homepage = "https://github.com/JustinSDK/dotSCAD";
> +    license = lib.licenses.lgpl3;

`lgpl3` is deprecated please use either `lgpl3Only` or `lgpl3Plus` in this case i would use `lgpl3Only` as i could not find any indication that indicated the otherwise.
```suggestion
    license = lib.licenses.lgpl3Only;
```
