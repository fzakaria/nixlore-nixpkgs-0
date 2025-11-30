From: "CaptainJawZ" <CaptainJawZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] furtherance: 1.8.3 -> 25.3.0
Date: Sun, 30 Nov 2025 23:49:10 +0000
Message-ID: <466097.rc2575226267@nixpkgs.nixlore.dev>
In-Reply-To: <466097.patch.8e4f748779b0@nixpkgs.nixlore.dev>
References: <466097@nixpkgs.nixlore.dev> <466097.patch.8e4f748779b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466097#discussion_r2575226267
X-GitHub-Login: CaptainJawZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/furtherance/package.nix b/pkgs/by-name/fu/furtherance/package.nix
> @@ -3,61 +3,71 @@
> [...]
> -    meson
> -    ninja
> +    # appstream-glib
> +    # desktop-file-utils
> +    # rustPlatform.cargoSetupHook
> +    # cargo
> +    # rustc
> +    # wrapGAppsHook4

I think it will be cleaner to get rid of these commented out lines.
