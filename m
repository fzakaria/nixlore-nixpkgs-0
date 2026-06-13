From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2ray-rules-dat: init at 202606122311
Date: Sat, 13 Jun 2026 17:28:52 +0000
Message-ID: <531413.rc3408323323@nixpkgs.nixlore.dev>
In-Reply-To: <531413.patch.235e50ae509c@nixpkgs.nixlore.dev>
References: <531413@nixpkgs.nixlore.dev> <531413.patch.235e50ae509c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531413#discussion_r3408323323
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/v2/v2ray-rules-dat/package.nix b/pkgs/by-name/v2/v2ray-rules-dat/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  inherit version;
> +  strictDeps = true;
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/share/v2ray
> +    cp ${geoipDat} $out/share/v2ray/geoip.dat
> +    cp ${geositeDat} $out/share/v2ray/geosite.dat

would be nice to use `install` helper here
