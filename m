From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.kenjutu: init at 0.2.4
Date: Fri, 31 Jul 2026 00:33:52 +0000
Message-ID: <547493.rc3687200362@nixpkgs.nixlore.dev>
In-Reply-To: <547493.r4824360554@nixpkgs.nixlore.dev>
References: <547493@nixpkgs.nixlore.dev> <547493.r4824360554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547493#discussion_r3687200362
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kenjutu-bin/package.nix b/pkgs/by-name/ke/kenjutu-bin/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +let
> +  src = fetchFromGitHub {
> +    owner = "Yuki-bun";
> +    repo = "kenjutu";
> +    rev = "606cb3a779c2889d368aa7cca10d0c078c1b4080";
> +    hash = "sha256-6jeldVdHZFsDRzersREn0Ktio0pkgIkIEQQZYRXfo0E=";
> +  };
> +  cargoToml = builtins.fromTOML (builtins.readFile "${src}/Cargo.toml");

Please, don't do this and set the version manually instead.
