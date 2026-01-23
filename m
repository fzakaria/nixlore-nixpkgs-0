From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: use native distribution
Date: Fri, 23 Jan 2026 23:18:01 +0000
Message-ID: <482591.rc2723158021@nixpkgs.nixlore.dev>
In-Reply-To: <482591.patch.9fd94165ec6c@nixpkgs.nixlore.dev>
References: <482591@nixpkgs.nixlore.dev> <482591.patch.9fd94165ec6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482591#discussion_r2723158021
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -5,54 +5,61 @@
>  {
>    lib,
>    stdenv,
> -  buildNpmPackage,
> -  fetchzip,
> +  fetchurl,
> +  makeWrapper,

```suggestion
  makeBinaryWrapper,
```
