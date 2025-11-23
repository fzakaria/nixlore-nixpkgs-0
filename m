From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfprint-2-tod1-broadcom: 5.12.018 -> 5.15.285-5.15.010.0; libfprint-2-tod1-broadcom-cv3plus: init at 6.3.299-6.3.040.0
Date: Sun, 23 Nov 2025 02:15:49 +0000
Message-ID: <457679.rc2553707440@nixpkgs.nixlore.dev>
In-Reply-To: <457679.patch.965e4b4aebc6@nixpkgs.nixlore.dev>
References: <457679@nixpkgs.nixlore.dev> <457679.patch.965e4b4aebc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457679#discussion_r2553707440
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfprint-2-tod1-broadcom-cv3plus/package.nix b/pkgs/by-name/li/libfprint-2-tod1-broadcom-cv3plus/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +  lib,
> +  libfprint-tod,
> +  openssl,
> +  patchelfUnstable, # have to use patchelfUnstable to support --rename-dynamic-symbols
> +  stdenv,
> +}:
> +
> +# Based on the package definition of `pkgs/by-name/li/libfprint-2-tod1-broadcom`

```suggestion
```
