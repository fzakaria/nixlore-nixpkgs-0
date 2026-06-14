From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] run0-sudo-shim: init at 1.3.1
Date: Sun, 14 Jun 2026 11:16:12 +0000
Message-ID: <531037.rc3409443639@nixpkgs.nixlore.dev>
In-Reply-To: <531037.rc3405820322@nixpkgs.nixlore.dev>
References: <531037@nixpkgs.nixlore.dev> <531037.rc3405820322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531037#discussion_r3409443639
X-GitHub-Login: zimward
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

good catch. didn't even think of looking.
