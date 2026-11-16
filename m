From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sweethome3d: migrate to by-name, remove upsell, fix wrapper and desktop integration
Date: Mon, 16 Nov 2026 14:09:28 +0000
Message-ID: <586416.rc4586775801@nixpkgs.nixlore.dev>
In-Reply-To: <586416.patch.b4141c0f0599@nixpkgs.nixlore.dev>
References: <586416@nixpkgs.nixlore.dev> <586416.patch.b4141c0f0599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586416#discussion_r4586775801
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sweethome3d-furniture-editor/package.nix b/pkgs/by-name/sw/sweethome3d-furniture-editor/package.nix
> @@ -0,0 +1,99 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchzip,
> +  makeWrapper,

Nit

```suggestion
  makeBinaryWrapper,
```
