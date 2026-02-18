From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ugdb: init at 0.1.12
Date: Wed, 18 Feb 2026 05:31:47 +0000
Message-ID: <491549.rc2820434900@nixpkgs.nixlore.dev>
In-Reply-To: <491549.rc2820245112@nixpkgs.nixlore.dev>
References: <491549@nixpkgs.nixlore.dev> <491549.rc2820245112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491549#discussion_r2820434900
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ug/ugdb/package.nix b/pkgs/by-name/ug/ugdb/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  fetchFromGitHub,
> +  rustPlatform,
> +
> +  pkg-config,
> +
> +  oniguruma,
> +}:
> +rustPlatform.buildRustPackage rec {

I had always wondered what the difference was... Thanks!
