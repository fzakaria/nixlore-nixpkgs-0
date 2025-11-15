From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lenmus: 6.0.1 -> 6.0.1-unstable-2025-09-15
Date: Sat, 15 Nov 2025 09:51:55 +0000
Message-ID: <459910.rc2529739465@nixpkgs.nixlore.dev>
In-Reply-To: <459910.patch.b23c04b1b1a8@nixpkgs.nixlore.dev>
References: <459910@nixpkgs.nixlore.dev> <459910.patch.b23c04b1b1a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459910#discussion_r2529739465
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lenmus/package.nix b/pkgs/by-name/le/lenmus/package.nix
> @@ -23,23 +23,15 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "lenmus";
> -  version = "6.0.1";
> +  version = "6.0.1-unstable-2023-05-14";

This date is wrong should probably be

```suggestion
  version = "6.0.1-unstable-2025-09-15";
```
