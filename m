From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdcc-cli: Init with 0.1.0
Date: Mon, 21 Jul 2025 06:01:34 +0000
Message-ID: <427039.rc2218270058@nixpkgs.nixlore.dev>
In-Reply-To: <427039@nixpkgs.nixlore.dev>
References: <427039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427039#discussion_r2218270058
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdcc-cli/package.nix b/pkgs/by-name/xd/xdcc-cli/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-qAQkKGyLEUR4Pf5KVjqBsdyFxsgD/docRWKrQsf7KVo=";
> +
> +  meta = with lib; {
> +    description = "A CLI tool for downloading files using XDCC written in Rust";
> +    homepage = "https://github.com/guilherme-n-l/xdcc-cli";

Also, why point to your fork? You don't have any commits there, nor you're packaging it
