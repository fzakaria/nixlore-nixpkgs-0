From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlroots_0_18: drop
Date: Wed, 13 May 2026 09:00:44 +0000
Message-ID: <519698.rc3232853615@nixpkgs.nixlore.dev>
In-Reply-To: <519698.patch.59d7078680db@nixpkgs.nixlore.dev>
References: <519698@nixpkgs.nixlore.dev> <519698.patch.59d7078680db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519698#discussion_r3232853615
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
> @@ -159,7 +159,7 @@ stdenv.mkDerivation (finalAttrs: {
>      vulkan-headers
>    ]
>    ++ lib.optionals enableExecutable (
> -    wlroots_0_18.buildInputs
> +    wlroots_0_19.buildInputs

You can directly use wlroots_0_20 here, as their buildInputs are exactly the same.
