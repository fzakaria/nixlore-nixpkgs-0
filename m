From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libtatsu: init at 1.0.5; idevicerestore: 1.0.0+date=2023-05-23 -> 1.0.0-unstable-2025-08-21
Date: Thu, 21 Aug 2025 13:37:55 +0000
Message-ID: <435575.rc2291093904@nixpkgs.nixlore.dev>
In-Reply-To: <435575.patch.9e871d5514aa@nixpkgs.nixlore.dev>
References: <435575@nixpkgs.nixlore.dev> <435575.patch.9e871d5514aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435575#discussion_r2291093904
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtatsu/package.nix b/pkgs/by-name/li/libtatsu/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  preAutoreconf = ''
> +    echo ${version} > .tarball-version
> +    export PACKAGE_VERSION=${version}
> +  '';
> +
> +  meta = with lib; {

Please try to avoid with lib
