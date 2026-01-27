From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mkFont: init builder (also migrate fonts as proof-of-concept)
Date: Tue, 27 Jan 2026 04:28:15 +0000
Message-ID: <483493.rc2730196804@nixpkgs.nixlore.dev>
In-Reply-To: <483493.patch.d263ce5aad93@nixpkgs.nixlore.dev>
References: <483493@nixpkgs.nixlore.dev> <483493.patch.d263ce5aad93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483493#discussion_r2730196804
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/barlow/package.nix b/pkgs/by-name/ba/barlow/package.nix
> @@ -1,31 +1,21 @@
> [...]
>    };
>  
> -  installPhase = ''
> -    runHook preInstall
> -
> -    install -Dm644 fonts/otf/*.otf -t $out/share/fonts/opentype
> -    install -Dm644 fonts/ttf/*.ttf fonts/gx/*.ttf -t $out/share/fonts/truetype
> -    install -Dm644 fonts/eot/*.eot -t $out/share/fonts/eot

No eot font support in the new builder ?
