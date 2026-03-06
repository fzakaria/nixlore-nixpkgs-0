From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat-matrix-rs: init at 0-unstable-2025-10-09
Date: Fri, 06 Mar 2026 15:13:56 +0000
Message-ID: <491595.rc2896323711@nixpkgs.nixlore.dev>
In-Reply-To: <491595.patch.e2607465548e@nixpkgs.nixlore.dev>
References: <491595@nixpkgs.nixlore.dev> <491595.patch.e2607465548e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491595#discussion_r2896323711
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weechat-matrix-rs/package.nix b/pkgs/by-name/we/weechat-matrix-rs/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    openssl
> +    sqlite
> +  ];
> +  postInstall = ''
> +    mkdir -p $out/lib/weechat/plugins
> +    mv $out/lib/libmatrix${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/weechat/plugins/matrix${stdenv.hostPlatform.extensions.sharedLibrary}
> +  '';
> +  passthru.tests.load-plugin =

Some empty lines really do not hurt to increase readability and reduce merge conflicts.
