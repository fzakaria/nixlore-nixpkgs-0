From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] run0-sudo-shim: init at 1.3.1
Date: Fri, 12 Jun 2026 19:37:51 +0000
Message-ID: <531037.rc3405820322@nixpkgs.nixlore.dev>
In-Reply-To: <531037.patch.0f33c86ea293@nixpkgs.nixlore.dev>
References: <531037@nixpkgs.nixlore.dev> <531037.patch.0f33c86ea293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531037#discussion_r3405820322
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/run0-sudo-shim/package.nix b/pkgs/by-name/ru/run0-sudo-shim/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    repo = "run0-sudo-shim";
> +    tag = finalAttrs.version;
> +    hash = "sha256-QkDoEBgcWh/eKX8jxctMNEy08Sf8kpxXFhWbsygTWz8=";
> +  };
> +
> +  cargoHash = "sha256-ly2e2x1Z1XEXblGqWi+/r5q2FmvpekVfzGVGm+S1xio=";
> +
> +  strictDeps = true;

I think `buildRustPackage` already set `strictDeps` (it does not set `__structuredAttrs` though), but that's not an issue.
