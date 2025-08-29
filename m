From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lux-cli: 0.15.1 -> 0.17.0
Date: Fri, 29 Aug 2025 06:52:03 +0000
Message-ID: <438110.rc2309317746@nixpkgs.nixlore.dev>
In-Reply-To: <438110.patch.1f283613a5aa@nixpkgs.nixlore.dev>
References: <438110@nixpkgs.nixlore.dev> <438110.patch.1f283613a5aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438110#discussion_r2309317746
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lux-cli/package.nix b/pkgs/by-name/lu/lux-cli/package.nix
> @@ -40,6 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    nativeBuildInputs = [
>      installShellFiles
>      makeWrapper
> +    perl

issue: lux only depends on perl if the `vendored` feature is enabled (it isn't by default).

There's no need to add it here.
