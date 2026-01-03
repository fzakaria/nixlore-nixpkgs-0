From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cargo-codspeed: 3.0.5 -> 4.2.0, modernize, adopt
Date: Sat, 03 Jan 2026 23:05:20 +0000
Message-ID: <476212.rc2659201002@nixpkgs.nixlore.dev>
In-Reply-To: <476212.rc2659197433@nixpkgs.nixlore.dev>
References: <476212@nixpkgs.nixlore.dev> <476212.rc2659197433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476212#discussion_r2659201002
X-GitHub-Login: Hythera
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

This snuck in unintentionally oops. I tinkered a bit around with `cel-go` and forgot that I still had the changes in my current work-tree. I don't know how I missed this...
