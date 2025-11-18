From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aegis-rs: init at 0.5.0
Date: Tue, 18 Nov 2025 01:31:41 +0000
Message-ID: <462318.rc2536021225@nixpkgs.nixlore.dev>
In-Reply-To: <462318.patch.6ab57d621e61@nixpkgs.nixlore.dev>
References: <462318@nixpkgs.nixlore.dev> <462318.patch.6ab57d621e61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462318#discussion_r2536021225
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aegis-rs/package.nix b/pkgs/by-name/ae/aegis-rs/package.nix
> @@ -0,0 +1,27 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
