From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dedoc: init at 0.2.8
Date: Mon, 10 Nov 2025 22:04:08 +0000
Message-ID: <453352.rc2512111845@nixpkgs.nixlore.dev>
In-Reply-To: <453352.patch.7729ef2cb3f7@nixpkgs.nixlore.dev>
References: <453352@nixpkgs.nixlore.dev> <453352.patch.7729ef2cb3f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453352#discussion_r2512111845
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dedoc/package.nix b/pkgs/by-name/de/dedoc/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "dedoc";
> +  version = "0.2.8";

```suggestion
  version = "0.2.8-unstable-2025-06-14";
```
