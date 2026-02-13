From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weathr: init at 1.4.0
Date: Fri, 13 Feb 2026 22:00:06 +0000
Message-ID: <489687.rc2806282759@nixpkgs.nixlore.dev>
In-Reply-To: <489687.patch.038c6af60d18@nixpkgs.nixlore.dev>
References: <489687@nixpkgs.nixlore.dev> <489687.patch.038c6af60d18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489687#discussion_r2806282759
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weathr/package.nix b/pkgs/by-name/we/weathr/package.nix
> @@ -0,0 +1,21 @@
> +{
> +  lib,
> +  pkgs,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +pkgs.rustPlatform.buildRustPackage {

You should import `rustPlatform` directly

```suggestion
rustPlatform.buildRustPackage {
```
