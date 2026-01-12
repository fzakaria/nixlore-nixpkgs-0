From: "GeoffreyFrogeye" <GeoffreyFrogeye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zelbar: init at 1.2.0
Date: Mon, 12 Jan 2026 19:55:01 +0000
Message-ID: <472969.rc2683705699@nixpkgs.nixlore.dev>
In-Reply-To: <472969.rc2649337881@nixpkgs.nixlore.dev>
References: <472969@nixpkgs.nixlore.dev> <472969.rc2649337881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472969#discussion_r2683705699
X-GitHub-Login: GeoffreyFrogeye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zelbar/package.nix b/pkgs/by-name/ze/zelbar/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  pkg-config,
> +  wayland,
> +  wayland-protocols,
> +  wayland-scanner,
> +  zig_0_15,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

Ah yeah, that's cleaner. Applied.
