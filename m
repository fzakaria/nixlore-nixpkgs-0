From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flux-build: init at 3.0.10
Date: Fri, 05 Sep 2025 13:56:49 +0000
Message-ID: <440282.rc2325178077@nixpkgs.nixlore.dev>
In-Reply-To: <440282.patch.95d4c6bc0b9b@nixpkgs.nixlore.dev>
References: <440282@nixpkgs.nixlore.dev> <440282.patch.95d4c6bc0b9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440282#discussion_r2325178077
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flux-build/package.nix b/pkgs/by-name/fl/flux-build/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    homepage = "https://github.com/DoodleScheduling/flux-build";
> +    license = lib.licenses.asl20;
> +    changelog = "https://github.com/DoodleScheduling/flux-build/releases/tag/v${finalAttrs.version}";
> +    mainProgram = "flux-build";
> +    maintainers = with lib.maintainers; [ MNThomson ];
> +    platforms = lib.platforms.unix;
> +  };
> +  passthru.updateScript = nix-update-script { };

`passthru`s are normally put right above `meta`
