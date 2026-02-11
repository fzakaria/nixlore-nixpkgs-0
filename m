From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] js8call: replace with js8call-improved
Date: Wed, 11 Feb 2026 15:50:57 +0000
Message-ID: <486609.rc2794052712@nixpkgs.nixlore.dev>
In-Reply-To: <486609.patch.389fddabdd62@nixpkgs.nixlore.dev>
References: <486609@nixpkgs.nixlore.dev> <486609.patch.389fddabdd62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486609#discussion_r2794052712
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/js8call/package.nix b/pkgs/by-name/js/js8call/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  ];
> +
> +  # The "install" target is apparently no longer supported so we have
> +  # to copy the built assets explicitly.
> +  # https://github.com/JS8Call-improved/JS8Call-improved/issues/115
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share/doc/js8call $out/share/icons/hicolor/128x128/apps $out/share/applications
> +    cp JS8Call $out/bin/

We should probably symlink it to js8call, too.
