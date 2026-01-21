From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phantom: init at 0-unstable-2025-12-22
Date: Wed, 21 Jan 2026 22:01:33 +0000
Message-ID: <482296.rc2714511745@nixpkgs.nixlore.dev>
In-Reply-To: <482296.patch.88280d0a2128@nixpkgs.nixlore.dev>
References: <482296@nixpkgs.nixlore.dev> <482296.patch.88280d0a2128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482296#discussion_r2714511745
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phantom/package.nix b/pkgs/by-name/ph/phantom/package.nix
> @@ -0,0 +1,53 @@
> +{
> +  stdenv,
> +  fetchFromGitea,
> +  qt6,
> +  cmark-gfm,
> +  cmake,
> +  pkg-config,
> +  lib

```suggestion
  lib,
```
