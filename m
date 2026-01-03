From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cargo-codspeed: 3.0.5 -> 4.2.0, modernize, adopt
Date: Sat, 03 Jan 2026 22:56:20 +0000
Message-ID: <476212.rc2659197433@nixpkgs.nixlore.dev>
In-Reply-To: <476212@nixpkgs.nixlore.dev>
References: <476212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476212#discussion_r2659197433
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/cel-spec/package.nix b/pkgs/by-name/ce/cel-spec/package.nix
> @@ -0,0 +1,17 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "google";
> +    repo = "cel-spec";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-D9NHnQerquU2nDhDIheHmzV2FUwKi+MfTO+sehMXudg=";
> +  };
> +
> +  vendorHash = "sha256-7Ngemih4jRO6VHSH2QxU/p1Q/E/ukUZ5wuUbZzRj6kA=";

This needs a `meta` attribute to be specified, please see [`pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md)
