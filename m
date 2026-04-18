From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fyrox-project-manager{-unwrapped,}: init at 1.0.1
Date: Sat, 18 Apr 2026 22:14:52 +0000
Message-ID: <503737.rc3105920147@nixpkgs.nixlore.dev>
In-Reply-To: <503737.patch.bc5c758308ac@nixpkgs.nixlore.dev>
References: <503737@nixpkgs.nixlore.dev> <503737.patch.bc5c758308ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503737#discussion_r3105920147
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fy/fyrox-project-manager/package.nix b/pkgs/by-name/fy/fyrox-project-manager/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  ];
> +
> +  cargoBuildFlags = [ "--package=fyrox-project-manager" ];
> +
> +  doCheck = false;
> +
> +  postInstall = ''
> +    install -Dm644 ${finalAttrs.src}/pics/logo.png $out/share/icons/hicolor/128x128/apps/fyrox.png

```suggestion
    install -Dm444 pics/logo.png $out/share/icons/hicolor/128x128/apps/fyrox.png
```
