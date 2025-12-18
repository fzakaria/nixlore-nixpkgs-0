From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-sweep: init at 0.8.0
Date: Thu, 18 Dec 2025 13:43:23 +0000
Message-ID: <472014.rc2631159211@nixpkgs.nixlore.dev>
In-Reply-To: <472014.patch.6b906cc026c0@nixpkgs.nixlore.dev>
References: <472014@nixpkgs.nixlore.dev> <472014.patch.6b906cc026c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472014#discussion_r2631159211
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-sweep/package.nix b/pkgs/by-name/ni/nix-sweep/package.nix
> @@ -0,0 +1,53 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  installShellFiles,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```

While not being official, `finalAttrs` seems to be the preferred way, see #315337
