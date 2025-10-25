From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monaspace: refactor variants into separate packages
Date: Sat, 25 Oct 2025 05:34:56 +0000
Message-ID: <452315.rc2462582311@nixpkgs.nixlore.dev>
In-Reply-To: <452315.rc2434466855@nixpkgs.nixlore.dev>
References: <452315@nixpkgs.nixlore.dev> <452315.rc2434466855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452315#discussion_r2462582311
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monaspace/package.nix b/pkgs/by-name/mo/monaspace/package.nix
> @@ -3,30 +3,25 @@
> [...]
>    installPhase = ''
>      runHook preInstall
>  
> -    pushd monaspace-v${finalAttrs.version}/fonts/
> -    install -Dm644 frozen/*.ttf -t $out/share/fonts/truetype
> -    install -Dm644 otf/*.otf -t $out/share/fonts/opentype
> -    install -Dm644 variable/*.ttf -t $out/share/fonts/truetype
> -    install -Dm644 webfonts/*.woff -t $woff/share/fonts/woff

I vote to keep them. By default they are not installed and are only provided as an option.
