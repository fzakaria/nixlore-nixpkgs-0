From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gram: Add gram-extensions output
Date: Mon, 31 Aug 2026 12:41:12 +0000
Message-ID: <558314.rc3894533561@nixpkgs.nixlore.dev>
In-Reply-To: <558314.patch.3168c29fe834@nixpkgs.nixlore.dev>
References: <558314@nixpkgs.nixlore.dev> <558314.patch.3168c29fe834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558314#discussion_r3894533561
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gram/package.nix b/pkgs/by-name/gr/gram/package.nix
> @@ -88,8 +92,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    cargoBuildFlags = [
>      "--package=gram"
>      "--package=cli"
> +    "--package=extension_cli"

Almost there, just need to remove this line and we're good to go :)
