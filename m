From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.scene_presets: Build frontend asset
Date: Sun, 26 Oct 2025 14:50:28 +0000
Message-ID: <455757.rc2463862056@nixpkgs.nixlore.dev>
In-Reply-To: <455757.rc2463814948@nixpkgs.nixlore.dev>
References: <455757@nixpkgs.nixlore.dev> <455757.rc2463814948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455757#discussion_r2463862056
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/hass-scene_presets/package.nix b/pkgs/servers/home-assistant/custom-components/hass-scene_presets/package.nix
> @@ -17,8 +18,31 @@ buildHomeAssistantComponent rec {
>      hash = "sha256-ESu7+65IeXYZLLqlkRlJA7+Ggo+X+YoWcpmMQiNzOTM=";
>    };
>  
> +  assets = buildNpmPackage {

Yeah, this should work with `fetchNpmDeps` inside the derivation.
