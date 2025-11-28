From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-paddle-ocr: init at 1.4.2
Date: Fri, 28 Nov 2025 23:12:34 +0000
Message-ID: <465378.rc2572643262@nixpkgs.nixlore.dev>
In-Reply-To: <465378.patch.4f61f9157338@nixpkgs.nixlore.dev>
References: <465378@nixpkgs.nixlore.dev> <465378.patch.4f61f9157338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465378#discussion_r2572643262
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-paddle-ocr/package.nix b/pkgs/by-name/ru/rust-paddle-ocr/package.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  cmake,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
Should be preferred nowadays, #315337
