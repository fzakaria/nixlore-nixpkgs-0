From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vastai: init at 0.5.0
Date: Thu, 13 Nov 2025 18:22:31 +0000
Message-ID: <456794.rc2524484260@nixpkgs.nixlore.dev>
In-Reply-To: <456794@nixpkgs.nixlore.dev>
References: <456794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456794#discussion_r2524484260
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vastai/package.nix b/pkgs/by-name/va/vastai/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    platforms = lib.platforms.all;
> +    mainProgram = "vastai";
> +    sourceProvenance = with lib.sourceTypes; [
> +      fromSource
> +    ];
> +  };
> +
> +  passthru.updateScript = nix-update-script { };

meta should always be ordered last in mkDerivation and passthru is usually just before it
