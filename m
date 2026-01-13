From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emoji-runner: init at 3.0.5
Date: Tue, 13 Jan 2026 21:02:15 +0000
Message-ID: <479812.rc2688113475@nixpkgs.nixlore.dev>
In-Reply-To: <479812.patch.f6aa2a624175@nixpkgs.nixlore.dev>
References: <479812@nixpkgs.nixlore.dev> <479812.patch.f6aa2a624175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479812#discussion_r2688113475
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emoji-runner/package.nix b/pkgs/by-name/em/emoji-runner/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  stdenv,
> +  lib,
> +  fetchFromGitHub,
> +  cmake,
> +  kdePackages,
> +  nix-update-script,
> +}:
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```

A little bit of a nit-pick but it seems like `finalAttrs` is preferred nowadays (see #315337).
