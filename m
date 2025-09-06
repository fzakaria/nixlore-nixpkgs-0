From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plakar: init at 1.0.3
Date: Sat, 06 Sep 2025 12:59:04 +0000
Message-ID: <440426.rc2327318641@nixpkgs.nixlore.dev>
In-Reply-To: <440426.patch.f8d0dc70c010@nixpkgs.nixlore.dev>
References: <440426@nixpkgs.nixlore.dev> <440426.patch.f8d0dc70c010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440426#discussion_r2327318641
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plakar/package.nix b/pkgs/by-name/pl/plakar/package.nix
> @@ -0,0 +1,36 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  fuse,
> +}:
> +buildGoModule rec {

How about using `finalAttrs` instead of `rec`?
```suggestion
buildGoModule (finalAttrs: {
```
