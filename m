From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installFonts: error about woff files being present
Date: Tue, 31 Mar 2026 06:57:16 +0000
Message-ID: <504978.rc3013907611@nixpkgs.nixlore.dev>
In-Reply-To: <504978.rc3011378732@nixpkgs.nixlore.dev>
References: <504978@nixpkgs.nixlore.dev> <504978.rc3011378732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504978#discussion_r3013907611
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/install-fonts.sh b/pkgs/build-support/setup-hooks/install-fonts.sh
> @@ -41,10 +41,27 @@ installFonts() {
>    installFont 'bdf' "$out/share/fonts/misc"
>    installFont 'otb' "$out/share/fonts/misc"
>    installFont 'psf' "$out/share/consolefonts"
> +  installFont 'conf' "$out/etc/fonts/conf.d"

Good point, so the user still has to install the font config files themselves?
