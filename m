From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rod: init at 0.1.13
Date: Mon, 01 Dec 2025 18:27:30 +0000
Message-ID: <462856.rc2578188012@nixpkgs.nixlore.dev>
In-Reply-To: <462856.patch.6054332a9b3d@nixpkgs.nixlore.dev>
References: <462856@nixpkgs.nixlore.dev> <462856.patch.6054332a9b3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462856#discussion_r2578188012
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rod/package.nix b/pkgs/by-name/ro/rod/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  name = "rod";

```suggestion
  pname = "rod";
```
