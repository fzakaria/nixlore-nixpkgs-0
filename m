From: "leafblowersama" <leafblowersama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-jellyfin-exporter: init 1.4.0
Date: Sun, 12 Apr 2026 11:46:54 +0000
Message-ID: <505978.rc3069409720@nixpkgs.nixlore.dev>
In-Reply-To: <505978.rc3068847187@nixpkgs.nixlore.dev>
References: <505978@nixpkgs.nixlore.dev> <505978.rc3068847187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505978#discussion_r3069409720
X-GitHub-Login: leafblowersama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-jellyfin-exporter/package.nix b/pkgs/by-name/pr/prometheus-jellyfin-exporter/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +      description = "Prometheus exporter for Jellyfin";
> +      homepage = "https://github.com/rebelcore/jellyfin_exporter";
> +      license = lib.licenses.asl20;
> +      maintainers = with lib.maintainers; [ zaz ];
> +      mainProgram = "jellyfin_exporter";
> +    };
> +  };
> +  testpkg = buildGoModule (baseAttrs // { buildTestBinaries = true; });

Well, as far as I can tell it works perfectly fine when running `nix-build -A prometheus-jellyfin-exporter.tests`, is there something else you would prefer to validate before OKing this ?
