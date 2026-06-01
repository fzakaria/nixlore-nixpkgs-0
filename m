From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotofetch: init at 0.2.22
Date: Mon, 01 Jun 2026 22:31:12 +0000
Message-ID: <526870.rc3337536102@nixpkgs.nixlore.dev>
In-Reply-To: <526870.patch.cad2211b6741@nixpkgs.nixlore.dev>
References: <526870@nixpkgs.nixlore.dev> <526870.patch.cad2211b6741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526870#discussion_r3337536102
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kotofetch/package.nix b/pkgs/by-name/ko/kotofetch/package.nix
> @@ -0,0 +1,29 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +}:
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
`finalAttrs` is a de-facto standard now
