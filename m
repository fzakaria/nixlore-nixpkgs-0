From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixinsight: rewrite
Date: Fri, 16 Jan 2026 14:33:39 +0000
Message-ID: <480103.rc2698744155@nixpkgs.nixlore.dev>
In-Reply-To: <480103.rc2698712958@nixpkgs.nixlore.dev>
References: <480103@nixpkgs.nixlore.dev> <480103.rc2698712958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480103#discussion_r2698744155
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixinsight/default.nix b/pkgs/by-name/pi/pixinsight/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [
> +      sheepforce
> +      kulczwoj
> +    ];
> +    platforms = [ "x86_64-linux" ];
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    hydraPlatforms = [ ];

This has been added here https://github.com/NixOS/nixpkgs/pull/190511 due to issues with nixpkgs-review.
