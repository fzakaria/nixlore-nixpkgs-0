From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zenoh-plugin-dds: init at 1.4.0
Date: Sat, 11 Oct 2025 03:17:44 +0000
Message-ID: <450850.rc2422442000@nixpkgs.nixlore.dev>
In-Reply-To: <450850.patch.feb21f976e82@nixpkgs.nixlore.dev>
References: <450850@nixpkgs.nixlore.dev> <450850.patch.feb21f976e82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450850#discussion_r2422442000
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zenoh-plugin-dds/package.nix b/pkgs/by-name/ze/zenoh-plugin-dds/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  cmake,
> +}:
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
consider switching to finalAttrs, but not required ultimately
