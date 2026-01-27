From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installFonts: init hook (also migrate fonts as proof of concept)
Date: Tue, 27 Jan 2026 20:38:35 +0000
Message-ID: <484477.rc2733739971@nixpkgs.nixlore.dev>
In-Reply-To: <484477.patch.ed2072a5206e@nixpkgs.nixlore.dev>
References: <484477@nixpkgs.nixlore.dev> <484477.patch.ed2072a5206e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484477#discussion_r2733739971
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/install-fonts.sh b/pkgs/build-support/setup-hooks/install-fonts.sh
> @@ -0,0 +1,51 @@
> [...]
> +        installFont 'bdf' "$out/share/fonts/misc"
> +        installFont 'otb' "$out/share/fonts/misc"
> +        installFont 'psf' "$out/share/consolefonts"
> +
> +        if [ -n "${webfont-}" ]; then
> +            installFont 'woff' "$webfont/share/fonts/woff"
> +            installFont 'woff2' "$webfont/share/fonts/woff2"
> +        fi

nit: indentation
