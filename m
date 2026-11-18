From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] openttd: update, openttd-opengfx: init at 8.0, openttd-catcodec: init at 1.1, openttd-opensfx: init at 1.0.3, openttd-openmsx: init at 0.4.2
Date: Wed, 18 Nov 2026 01:18:26 +0000
Message-ID: <589395.rc4608013635@nixpkgs.nixlore.dev>
In-Reply-To: <589395.patch.467a3c06a21a@nixpkgs.nixlore.dev>
References: <589395@nixpkgs.nixlore.dev> <589395.patch.467a3c06a21a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589395#discussion_r4608013635
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openttd-opensfx/package.nix b/pkgs/by-name/op/openttd-opensfx/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  makeFlags = [
> +    "INSTALL_DIR=${placeholder "out"}"
> +    "DIR_NAME=opensfx-${finalAttrs.version}"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };

```suggestion

```
