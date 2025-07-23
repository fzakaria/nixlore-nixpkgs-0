From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccinifier-gui: 9.0.0 -> 9.1.0; build from source
Date: Wed, 23 Jul 2025 18:08:59 +0000
Message-ID: <427816.rc2226300686@nixpkgs.nixlore.dev>
In-Reply-To: <427816.patch.7286705111bd@nixpkgs.nixlore.dev>
References: <427816@nixpkgs.nixlore.dev> <427816.patch.7286705111bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427816#discussion_r2226300686
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccinifier-gui/package.nix b/pkgs/by-name/ca/catppuccinifier-gui/package.nix
> @@ -3,79 +3,62 @@
> [...]
>  
>    nativeBuildInputs = [
> -    autoPatchelfHook
> +    cargo-tauri.hook
>      pkg-config
> -    copyDesktopItems
> +    nodejs
> +    yarnConfigHook

I think we'll need a wrapGAppsHook3, maybe for file dialog or something
