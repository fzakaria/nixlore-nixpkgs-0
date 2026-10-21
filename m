From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] hath-rust: 1.17.0 -> 1.18.0
Date: Wed, 21 Oct 2026 13:01:45 +0000
Message-ID: <576812.rc4337110438@nixpkgs.nixlore.dev>
In-Reply-To: <576812.patch.c305f542097b@nixpkgs.nixlore.dev>
References: <576812@nixpkgs.nixlore.dev> <576812.patch.c305f542097b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576812#discussion_r4337110438
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hath-rust/package.nix b/pkgs/by-name/ha/hath-rust/package.nix
> @@ -1,23 +1,23 @@
> [...]
> +  rustPackages_1_97,
>    fetchFromGitHub,
>    versionCheckHook,
>    nix-update-script,
>  }:
>  
> -rustPlatform.buildRustPackage (finalAttrs: {
> +rustPackages_1_97.buildRustPackage (finalAttrs: {

```suggestion
rustPackages_1_97.rustPlatform.buildRustPackage (finalAttrs: {
```
