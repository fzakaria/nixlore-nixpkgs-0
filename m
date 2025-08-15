From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e-imzo-manager: init at 0.1.1
Date: Fri, 15 Aug 2025 09:11:38 +0000
Message-ID: <433895.rc2278622380@nixpkgs.nixlore.dev>
In-Reply-To: <433895.patch.ffb190df0e0c@nixpkgs.nixlore.dev>
References: <433895@nixpkgs.nixlore.dev> <433895.patch.ffb190df0e0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433895#discussion_r2278622380
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e-/e-imzo-manager/package.nix b/pkgs/by-name/e-/e-imzo-manager/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    meson
> +    ninja
> +    pkg-config
> +    polkit
> +    rustc
> +    rustPlatform.cargoSetupHook
> +    wrapGAppsHook4
> +  ];

```nix
  nativeBuildInputs = [
    meson
    ninja
    pkg-config
    cargo
    rustPlatform.cargoSetupHook
    rustc
    desktop-file-utils
    wrapGAppsHook4
  ];
```

Looks like this is enough to get it to build, are the rest redundant?
