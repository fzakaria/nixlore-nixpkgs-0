From: "giggio" <giggio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bacon-ls: init at 0.23.0
Date: Tue, 28 Oct 2025 22:27:11 +0000
Message-ID: <456597.rc2471225293@nixpkgs.nixlore.dev>
In-Reply-To: <456597.rc2471194412@nixpkgs.nixlore.dev>
References: <456597@nixpkgs.nixlore.dev> <456597.rc2471194412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456597#discussion_r2471225293
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bacon-ls/package.nix b/pkgs/by-name/ba/bacon-ls/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "bacon-ls";
> +  version = "0.23.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "crisidev";
> +    repo = pname;
> +    rev = version;

There is no `v` in bacon-ls version.
