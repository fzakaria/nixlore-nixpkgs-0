From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprqt6engine: init at 0.1.0
Date: Wed, 08 Oct 2025 17:47:08 +0000
Message-ID: <437798.rc2414598688@nixpkgs.nixlore.dev>
In-Reply-To: <437798.rc2414222306@nixpkgs.nixlore.dev>
References: <437798@nixpkgs.nixlore.dev> <437798.rc2414222306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437798#discussion_r2414598688
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprqt6engine/package.nix b/pkgs/by-name/hy/hyprqt6engine/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,
> +  pkg-config,
> +  hyprlang,
> +  hyprutils,
> +  qt6Packages,
> +  version ? "0.1.0",

Likely a remnant of the upstream package.
