From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rido: init at 0.6.0
Date: Thu, 18 Sep 2025 16:55:35 +0000
Message-ID: <443904.rc2360300757@nixpkgs.nixlore.dev>
In-Reply-To: <443904.rc2357481590@nixpkgs.nixlore.dev>
References: <443904@nixpkgs.nixlore.dev> <443904.rc2357481590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443904#discussion_r2360300757
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rido/package.nix b/pkgs/by-name/ri/rido/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  fetchFromGitHub,
> +  rustPlatform,
> +  openssl,
> +  pkg-config,
> +}:
> +rustPlatform.buildRustPackage {
> +  pname = "rido";
> +  version = "0.6.0";

Fixed in latest push.
