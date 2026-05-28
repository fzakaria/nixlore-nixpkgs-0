From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazyspotify: init at 0.5.1
Date: Thu, 28 May 2026 20:14:41 +0000
Message-ID: <524059.rc3320380632@nixpkgs.nixlore.dev>
In-Reply-To: <524059.patch.134397760f23@nixpkgs.nixlore.dev>
References: <524059@nixpkgs.nixlore.dev> <524059.patch.134397760f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524059#discussion_r3320380632
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazyspotify/package.nix b/pkgs/by-name/la/lazyspotify/package.nix
> @@ -0,0 +1,49 @@
> +{
> +  buildGoModule,
> +  callPackage,
> +  fetchFromGitHub,
> +  lib,
> +  versionCheckHook,
> +}:

```suggestion
{
  buildGoModule,
  callPackage,
  fetchFromGitHub,
  lib,
  versionCheckHook,
  go-librespot ? callPackage ./go-librespot.nix { },
}:
```
