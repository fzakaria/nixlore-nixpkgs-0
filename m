From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ygege: init at 0.7.1
Date: Tue, 09 Dec 2025 01:13:39 +0000
Message-ID: <469008.rc2600700358@nixpkgs.nixlore.dev>
In-Reply-To: <469008.patch.5c7e0290af85@nixpkgs.nixlore.dev>
References: <469008@nixpkgs.nixlore.dev> <469008.patch.5c7e0290af85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469008#discussion_r2600700358
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yg/ygege/package.nix b/pkgs/by-name/yg/ygege/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +  cmake,
> +  pkg-config,
> +  git,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
Should be preferred nowadays, see #315337
