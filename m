From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutecosmic: init at 0.1-unstable-2026-01-21
Date: Mon, 23 Feb 2026 15:20:35 +0000
Message-ID: <493054.rc2841445581@nixpkgs.nixlore.dev>
In-Reply-To: <493054.patch.cf5a0ed45c32@nixpkgs.nixlore.dev>
References: <493054@nixpkgs.nixlore.dev> <493054.patch.cf5a0ed45c32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493054#discussion_r2841445581
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cutecosmic/package.nix b/pkgs/by-name/cu/cutecosmic/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "IgKh";
> +    repo = "cutecosmic";
> +    rev = "8e584418f69eeeaee8574c4a48cc92ef27fd610e";
> +    hash = "sha256-jKiO+WlNHM1xavKdB6PrGd3HmTgnyL1vjh0Ps1HcWx4=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoVendor {

Could you add a comment why we're "manually vendoring" (for the lack of a better word) by specifying `cargoDeps` instead of just specifying `cargoHash`?
