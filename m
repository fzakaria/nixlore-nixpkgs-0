From: "tonybanters" <tonybanters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] oxwm: init at 0.9.0
Date: Fri, 05 Dec 2025 06:27:40 +0000
Message-ID: <467382.rc2591558837@nixpkgs.nixlore.dev>
In-Reply-To: <467382.rc2590462359@nixpkgs.nixlore.dev>
References: <467382@nixpkgs.nixlore.dev> <467382.rc2590462359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467382#discussion_r2591558837
X-GitHub-Login: tonybanters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ox/oxwm/package.nix b/pkgs/by-name/ox/oxwm/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +  pkg-config,
> +  xorg,
> +  freetype,
> +  fontconfig,
> +}:
> +rustPlatform.buildRustPackage rec {

Updated.
