From: "Kalkaro" <Kalkaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapor: init at 0.1.0
Date: Sat, 14 Nov 2026 18:21:01 +0000
Message-ID: <536886.rc4575063196@nixpkgs.nixlore.dev>
In-Reply-To: <536886.rc4566246299@nixpkgs.nixlore.dev>
References: <536886@nixpkgs.nixlore.dev> <536886.rc4566246299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536886#discussion_r4575063196
X-GitHub-Login: Kalkaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vapor/package.nix b/pkgs/by-name/va/vapor/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  build-system = [
> +    python3Packages.setuptools
> +  ];
> +
> +  nativeBuildInputs = [
> +    gobject-introspection
> +    wrapGAppsHook4

Done, `dontWrapGApps = true` and the GApps args are now added to `makeWrapperArgs` in `preFixup`.
