From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/installFonts: init hook docs in manual
Date: Mon, 02 Mar 2026 23:21:46 +0000
Message-ID: <495663.rc2875198081@nixpkgs.nixlore.dev>
In-Reply-To: <495663.rc2875167745@nixpkgs.nixlore.dev>
References: <495663@nixpkgs.nixlore.dev> <495663.rc2875167745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495663#discussion_r2875198081
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/installFonts.section.md b/doc/hooks/installFonts.section.md
> @@ -0,0 +1,14 @@
> +# `installFonts` {#installfonts}
> +
> +This hook installs common font formats to the proper location. In its default state, the hook automatically handles ttf, ttc, otf, bdf, and psf. Given a `webfont` output, woff and woff2 formats will be installed under this output.
> +
> +The automatic behavior of the hook can be disabled by setting the `dontInstallFonts` variable to true.

Mainly just for parity with other hooks, tbh. I'm not clever enough to think of an example offhand but maybe someone wants convenience the individual `installFont` but none of the automated formats apply.
