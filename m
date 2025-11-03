From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.advanced-camera-card: 7.19.0 -> 7.19.1
Date: Mon, 03 Nov 2025 02:42:40 +0000
Message-ID: <457958.rc2485192313@nixpkgs.nixlore.dev>
In-Reply-To: <457958.patch.b83206434c64@nixpkgs.nixlore.dev>
References: <457958@nixpkgs.nixlore.dev> <457958.patch.b83206434c64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457958#discussion_r2485192313
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/advanced-camera-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/advanced-camera-card/package.nix
> @@ -6,11 +6,11 @@
> [...]
>  
>    src = fetchzip {
>      url = "https://github.com/dermotduffy/advanced-camera-card/releases/download/v${version}/advanced-camera-card.zip";
> -    hash = "sha256-3HWkKUPuQ6rSIxvMiyXe5MNvmKMIS3sCv+KYOGMEun8=";
> +    hash = "sha256-NkVgzmWnh+rB5joBA4RcGnrdLCZJ0n5aeDwv0rDsfYI=";
>    };
>  
>    # TODO: build from source once yarn berry support lands in nixpkgs

This should be doable now.
