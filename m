From: "blemouzy" <blemouzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] envoluntary: init at 0.1.4
Date: Wed, 11 Feb 2026 17:02:41 +0000
Message-ID: <489171.rc2794440989@nixpkgs.nixlore.dev>
In-Reply-To: <489171.rc2794246661@nixpkgs.nixlore.dev>
References: <489171@nixpkgs.nixlore.dev> <489171.rc2794246661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489171#discussion_r2794440989
X-GitHub-Login: blemouzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/envoluntary/package.nix b/pkgs/by-name/en/envoluntary/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "envoluntary";
> +  version = "0.1.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "dfrankland";
> +    repo = "envoluntary";
> +    rev = "envoluntary-v${version}";

OK, modified
