From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-committer: init at 0-unstable-2024-07-09
Date: Tue, 29 Jul 2025 16:47:12 +0000
Message-ID: <429404.rc2240417863@nixpkgs.nixlore.dev>
In-Reply-To: <429404.patch.bdfd88d6f830@nixpkgs.nixlore.dev>
References: <429404@nixpkgs.nixlore.dev> <429404.patch.bdfd88d6f830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429404#discussion_r2240417863
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixpkgs-committer/package.nix b/pkgs/by-name/ni/nixpkgs-committer/package.nix
> @@ -0,0 +1,52 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchurl,
> +  bashNonInteractive,
> +  gh,
> +  makeWrapper,

```suggestion
  makeBinaryWrapper,
```
