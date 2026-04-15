From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Wed, 15 Apr 2026 09:51:06 +0000
Message-ID: <506150.rc3085552163@nixpkgs.nixlore.dev>
In-Reply-To: <506150.patch.009fb06992a8@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.patch.009fb06992a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3085552163
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm-unwrapped/package.nix b/pkgs/by-name/mp/mpm-unwrapped/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    maintainers = with lib.maintainers; [ djmaxus ];
> +    platforms = lib.attrNames finalAttrs.passthru.supportedPlatforms;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    mainProgram = "mpm";
> +  };
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;

for `nixpkgs-vet`
