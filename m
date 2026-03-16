From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gati: init at 0.8.0
Date: Mon, 16 Mar 2026 23:26:31 +0000
Message-ID: <499145.rc2943539526@nixpkgs.nixlore.dev>
In-Reply-To: <499145.patch.d76232072893@nixpkgs.nixlore.dev>
References: <499145@nixpkgs.nixlore.dev> <499145.patch.d76232072893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499145#discussion_r2943539526
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gati/package.nix b/pkgs/by-name/ga/gati/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  cmake,
> +  oniguruma,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "gati";
> +  version = "0.5.0";

Please bump this to version `0.7.0`
