From: "benhaskins" <benhaskins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shantell-sans: init at 1.011
Date: Tue, 02 Jun 2026 09:07:03 +0000
Message-ID: <526443.rc3339994422@nixpkgs.nixlore.dev>
In-Reply-To: <526443.rc3333368686@nixpkgs.nixlore.dev>
References: <526443@nixpkgs.nixlore.dev> <526443.rc3333368686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526443#discussion_r3339994422
X-GitHub-Login: benhaskins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shantell-sans/package.nix b/pkgs/by-name/sh/shantell-sans/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  src = fetchzip {
> +    url = "https://github.com/arrowtype/shantell-sans/releases/download/${version}/Shantell_Sans_${version}.zip";
> +    hash = "sha256-xgE4BSl2A7yeVP5hWWUViBDoU8pZ8KkJJrsSfGRIjOk=";
> +  };
> +
> +  # No compilation/build phase is required for pre-built fonts
> +  dontBuild = true;

This is just packaging the existing released fonts. Do I need to perform a from source build to generate the same released artifacts ?
