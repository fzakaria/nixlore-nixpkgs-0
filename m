From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sift-rs: add package for rupurt/sift
Date: Thu, 09 Jul 2026 14:42:38 +0000
Message-ID: <498569.rc3552494499@nixpkgs.nixlore.dev>
In-Reply-To: <498569.patch.d4e349b17ba7@nixpkgs.nixlore.dev>
References: <498569@nixpkgs.nixlore.dev> <498569.patch.d4e349b17ba7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498569#discussion_r3552494499
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sift-rs/package.nix b/pkgs/by-name/si/sift-rs/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "sift";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-1ngTLt5whz5NT2aklwPnx7PaR9iUfq8niHtMWUXbnSU=";
> +  };
> +
> +  cargoHash = "sha256-/1HbCyTl6uEmzxEqLxzQKyC6zqIx7RkPbewbKBwXTqw=";
> +
> +  doCheck = false;

Please add a comment why the tests are not run.
