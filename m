From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Sat, 24 Jan 2026 17:39:23 +0000
Message-ID: <479368.rc2724428556@nixpkgs.nixlore.dev>
In-Reply-To: <479368.rc2687451215@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.rc2687451215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2724428556
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix
> @@ -0,0 +1,194 @@
> [...]
> +      description = "Official launcher for Hytale";
> +      homepage = "https://hytale.com";
> +      license = lib.licenses.unfreeRedistributable;
> +      maintainers = with lib.maintainers; [ karol-broda ];
> +      mainProgram = "hytale-launcher";
> +      platforms = [ "x86_64-linux" ];
> +      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    };

Done.
