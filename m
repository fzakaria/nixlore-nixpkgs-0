From: "lykaz" <lykaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tidal-for-mac: Add native macOS Tidal client
Date: Thu, 23 Apr 2026 18:29:08 +0000
Message-ID: <512749.rc3132948689@nixpkgs.nixlore.dev>
In-Reply-To: <512749.rc3132805496@nixpkgs.nixlore.dev>
References: <512749@nixpkgs.nixlore.dev> <512749.rc3132805496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512749#discussion_r3132948689
X-GitHub-Login: lykaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tidal-for-mac/package.nix b/pkgs/by-name/ti/tidal-for-mac/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  dontBuild = true;
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/Applications"
> +    cp -a "$src" "$out/Applications/Tidal.app"

Thanks for the notice. But as far as I understood, this would only affect me if I would actually apply custom phases here right ?
