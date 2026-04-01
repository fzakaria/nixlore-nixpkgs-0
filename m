From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stochos: init at 0.2.0
Date: Wed, 01 Apr 2026 07:56:06 +0000
Message-ID: <504208.rc3020438423@nixpkgs.nixlore.dev>
In-Reply-To: <504208.patch.4293b82af418@nixpkgs.nixlore.dev>
References: <504208@nixpkgs.nixlore.dev> <504208.patch.4293b82af418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504208#discussion_r3020438423
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stochos/package.nix b/pkgs/by-name/st/stochos/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  cargoHash = "sha256-Rx8U1NPC2jERzI2nBfZhUxzUFYaaVc+PcbC6t3OMXQo=";
> +
> +  buildNoDefaultFeatures = true;
> +  buildFeatures = lib.optional withWayland "wayland" ++ lib.optional withX11 "x11";
> +
> +  nativeBuildInputs = lib.optional withWayland pkg-config;
> +  buildInputs = lib.optional withWayland wayland;
> +

Add update script and `versionCheckHook` if possible.
