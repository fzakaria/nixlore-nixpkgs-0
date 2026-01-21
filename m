From: "ehrenschwan-gh" <ehrenschwan-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argonaut: init at 2.14.1
Date: Wed, 21 Jan 2026 18:44:58 +0000
Message-ID: <474068.rc2713889413@nixpkgs.nixlore.dev>
In-Reply-To: <474068.rc2713814298@nixpkgs.nixlore.dev>
References: <474068@nixpkgs.nixlore.dev> <474068.rc2713814298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474068#discussion_r2713889413
X-GitHub-Login: ehrenschwan-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argonaut/package.nix b/pkgs/by-name/ar/argonaut/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  pname = "argonaut";
> +  version = "2.12.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "darksworm";
> +    repo = "argonaut";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-AE39NM8FkfuD6V32GYh02RrqQM4uaZPL2IgtZE6ceMA=";

Vendor actually stayed the same. I don't know how that works, but it is the same as the vendor hash in the most up to date flake on the upstream.
