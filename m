From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyhaj: init at version 0.2.0
Date: Mon, 29 Dec 2025 20:54:19 +0000
Message-ID: <474820.rc2651759614@nixpkgs.nixlore.dev>
In-Reply-To: <474820@nixpkgs.nixlore.dev>
References: <474820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474820#discussion_r2651759614
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyfin-tui-rs/package.nix b/pkgs/by-name/je/jellyfin-tui-rs/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  buildFeatures = lib.optional mpris "mpris";
> +
> +  meta = {
> +    description = "Terminal client for Jellyfin trying to reimplement parts of the web ui";
> +    license = lib.licenses.mit;
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];
> +    mainProgram = "jellyfin-tui-rs";
> +    homepage = "https://github.com/owo-uwu-nyaa/jellyfin-tui-rs";

As much as I love new contributions to nixpkgs, jellyfin, mpv and tuis, do you think it's a good idea to release this to nixpkgs directly given the lack of users and what seems to be heavy development activity?

I think a flake or non-flake nix setup upstream would suite this best until a stable 1.0 release gets tagged.

The above is just my opinion feel free to ignore it, I am not blocking the inclusion of this package by any means.
