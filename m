From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightway: init at 0-unstable-2025-09-04
Date: Sat, 06 Sep 2025 08:59:27 +0000
Message-ID: <440535.rc2326683191@nixpkgs.nixlore.dev>
In-Reply-To: <440535@nixpkgs.nixlore.dev>
References: <440535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440535#discussion_r2326683191
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightway-client/package.nix b/pkgs/by-name/li/lightway-client/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  cargoDepsName = "lightway";
> +
> +  cargoBuildFlags = lib.cli.toGNUCommandLine { } {
> +    package = "lightway-client";
> +    features = [ "io-uring" ];
> +  };
> +
> +  # Some tests rely on debug_assert! and fail in release.

Is there an upstream issue about this?
