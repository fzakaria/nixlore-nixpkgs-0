From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightway: init at 0-unstable-2025-09-04
Date: Sat, 06 Sep 2025 12:23:21 +0000
Message-ID: <440535.rc2327203672@nixpkgs.nixlore.dev>
In-Reply-To: <440535.rc2327196274@nixpkgs.nixlore.dev>
References: <440535@nixpkgs.nixlore.dev> <440535.rc2327196274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440535#discussion_r2327203672
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightway/package.nix b/pkgs/by-name/li/lightway/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  cargoDepsName = "lightway";
> +
> +  cargoBuildFlags = lib.cli.toGNUCommandLine { } {
> +    features = lib.optionals stdenv.hostPlatform.isLinux [
> +      "io-uring"
> +    ];
> +  };
> +

Yep makes sense
