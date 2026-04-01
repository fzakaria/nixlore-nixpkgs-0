From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smiley-sans: use installFonts hook
Date: Wed, 01 Apr 2026 13:35:14 +0000
Message-ID: <505696.rc3022153402@nixpkgs.nixlore.dev>
In-Reply-To: <505696.patch.7e4b58921565@nixpkgs.nixlore.dev>
References: <505696@nixpkgs.nixlore.dev> <505696.patch.7e4b58921565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505696#discussion_r3022153402
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smiley-sans/package.nix b/pkgs/by-name/sm/smiley-sans/package.nix
> @@ -3,25 +3,20 @@
> [...]
>      stripRoot = false;
>    };
>  
> -  installPhase = ''
> -    runHook preInstall
> -    install -Dm644 -t $out/share/fonts/opentype *.otf
> -    install -Dm644 -t $out/share/fonts/truetype *.ttf
> -    install -Dm644 -t $out/share/fonts/woff2 *.woff2

I don't wanna make a PR that get rid of `woff2` files, it seems to be the correct pattern but I can't find out where they are located afterward

(I can't request-for-changes myself)
