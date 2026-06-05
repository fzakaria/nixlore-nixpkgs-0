From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 18.5.0 -> 18.12.0
Date: Fri, 05 Jun 2026 01:44:28 +0000
Message-ID: <527809.rc3359847319@nixpkgs.nixlore.dev>
In-Reply-To: <527809.rc3358623554@nixpkgs.nixlore.dev>
References: <527809@nixpkgs.nixlore.dev> <527809.rc3358623554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527809#discussion_r3359847319
X-GitHub-Login: pineapplehunter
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

Most of the other packages with multiple hashes seem to keep the hashes inline, so I don't think this is a big issue. I often just search for "hash" in the editor to navigate around the file.
If it makes it easier for you to manage the source, I am fine with hoisting the hashes at the top of the source. What do you think?
