From: "lpulley" <lpulley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkwebfont: init at 0.2.0-alpha10
Date: Fri, 25 Jul 2025 18:59:05 +0000
Message-ID: <427063.rc2231819540@nixpkgs.nixlore.dev>
In-Reply-To: <427063.rc2218306451@nixpkgs.nixlore.dev>
References: <427063@nixpkgs.nixlore.dev> <427063.rc2218306451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427063#discussion_r2231819540
X-GitHub-Login: lpulley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mkwebfont/package.nix b/pkgs/by-name/mk/mkwebfont/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  passthru.tests.version = testers.testVersion { package = mkwebfont; };
> +
> +  meta = {
> +    description = "Simple tool for turning .ttf/.otf files into webfonts";
> +    mainProgram = "mkwebfont";
> +    homepage = "https://github.com/Lymia/mkwebfont";
> +    changelog = "https://github.com/Lymia/mkwebfont/raw/v${version}/RELEASES.md";

Understood! `zola` is `raw`, so I was imitating that.
