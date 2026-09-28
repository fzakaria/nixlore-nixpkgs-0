From: "cakeforcat" <cakeforcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plenty: init at 0.1.0
Date: Mon, 28 Sep 2026 19:41:24 +0000
Message-ID: <566012.rc4126321515@nixpkgs.nixlore.dev>
In-Reply-To: <566012.rc4086814800@nixpkgs.nixlore.dev>
References: <566012@nixpkgs.nixlore.dev> <566012.rc4086814800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566012#discussion_r4126321515
X-GitHub-Login: cakeforcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plenty/package.nix b/pkgs/by-name/pl/plenty/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pkg-config,
> +  nix-update-script,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "plenty";
> +  version = "0.1.0-unstable-2025-10-30";
> +  __structuredAttrs = true;
> +  strictDeps = true;

hmm, the linter does not recognize this and requires both to be present for new packages
