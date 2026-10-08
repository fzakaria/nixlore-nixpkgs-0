From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide: remove explicit strictDeps from buildRustPackage packages
Date: Thu, 08 Oct 2026 20:15:50 +0000
Message-ID: <571730.rc4223691884@nixpkgs.nixlore.dev>
In-Reply-To: <571730.patch.57793cf78558@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev> <571730.patch.57793cf78558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730#discussion_r4223691884
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphest/package.nix b/pkgs/by-name/gr/graphest/package.nix
> @@ -156,7 +156,6 @@ stdenv.mkDerivation (finalAttrs: {
>        buildInputs = [
>          blas # needed here because -lblas is added to RUSTFLAGS
>        ];
> -      strictDeps = true;

I was wondering why this report `{"pname":"graphest","strictDeps":false}` for me, both in `NixOS:master` and `SFrijters:rsd/rust` but actually this `graphest.passthru.graph.strictDeps`! Maybe i would explicit this in the commit title :)
