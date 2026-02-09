From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gyre-fonts: 2.005 -> 2.501; modernize
Date: Mon, 09 Feb 2026 17:03:22 +0000
Message-ID: <467432.rc2783620049@nixpkgs.nixlore.dev>
In-Reply-To: <467432.rc2783613475@nixpkgs.nixlore.dev>
References: <467432@nixpkgs.nixlore.dev> <467432.rc2783613475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467432#discussion_r2783620049
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gy/gyre-fonts/package.nix b/pkgs/by-name/gy/gyre-fonts/package.nix
> @@ -4,21 +4,21 @@
> [...]
>    };
>  
>    installPhase = ''
>      runHook preInstall
>  
> -    mkdir -p $out/share/fonts/truetype
> -    cp *.otf $out/share/fonts/truetype
> +    install -Dm444 -t $out/share/fonts/opentype */*.otf

To be fair, this is only a nit, I would accept this pull request If you strongly disagree.
