From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 18.5.0 -> 18.12.0
Date: Fri, 05 Jun 2026 02:44:54 +0000
Message-ID: <527809.rc3360032742@nixpkgs.nixlore.dev>
In-Reply-To: <527809.rc3358623554@nixpkgs.nixlore.dev>
References: <527809@nixpkgs.nixlore.dev> <527809.rc3358623554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527809#discussion_r3360032742
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/super-productivity/package.nix b/pkgs/by-name/su/super-productivity/package.nix
> @@ -6,32 +6,47 @@
> [...]
> +    inherit version src;
> +    sourceRoot = "source/electron/wayland-idle-helper";
> +
> +    nativeBuildInputs = [ pkg-config ];
> +
> +    buildInputs = [ wayland ];
> +
> +    cargoHash = "sha256-u/GjzX8zykIqJlMR/611ADX2EcD1cb4Qr94EkI2sdlA=";

That’s fine I just wanted to check. I’ll hopefully be able to test this tomorrow thanks!
