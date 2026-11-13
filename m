From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapor: init at 0.1.0
Date: Fri, 13 Nov 2026 17:02:28 +0000
Message-ID: <536886.rc4566246299@nixpkgs.nixlore.dev>
In-Reply-To: <536886.patch.6852a8e50e03@nixpkgs.nixlore.dev>
References: <536886@nixpkgs.nixlore.dev> <536886.patch.6852a8e50e03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536886#discussion_r4566246299
X-GitHub-Login: SuperSandro2000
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

Please disable the automatic wrapping and add the args manually to pythons wrapper args, so we do not double wrap
