From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quien: init at 0.12.0
Date: Thu, 10 Sep 2026 13:30:51 +0000
Message-ID: <561716.rc3979576311@nixpkgs.nixlore.dev>
In-Reply-To: <561716.patch.688bb54cca92@nixpkgs.nixlore.dev>
References: <561716@nixpkgs.nixlore.dev> <561716.patch.688bb54cca92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561716#discussion_r3979576311
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quien/package.nix b/pkgs/by-name/qu/quien/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  fetchFromGitHub,
> +  lib,
> +  nix-update-script,
> +  stdenvNoCC,
> +  installShellFiles,
> +}:
> +
> +buildGo126Module (finalAttrs: {

```suggestion
buildGoModule (finalAttrs: {
```
`buildGoModule` is preferred so we don't have to change the whole tree when 126 is deprecated
