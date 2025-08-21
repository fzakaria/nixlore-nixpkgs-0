From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doxx: init at unstable-2025-08-19
Date: Thu, 21 Aug 2025 20:33:10 +0000
Message-ID: <435546.rc2292076712@nixpkgs.nixlore.dev>
In-Reply-To: <435546.patch.f67929f0b4f7@nixpkgs.nixlore.dev>
References: <435546@nixpkgs.nixlore.dev> <435546.patch.f67929f0b4f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435546#discussion_r2292076712
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/doxx/default.nix b/pkgs/tools/text/doxx/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, rustPlatform
> +, pkg-config
> +, xorg
> +, wayland
> +, libxkbcommon
> +}:
> +
> +rustPlatform.buildRustPackage rec {

Use `finalAttrs` patter
