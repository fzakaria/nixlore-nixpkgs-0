From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.eaf-camera: init at 0-unstable-2025-03-09
Date: Sat, 20 Sep 2025 13:20:36 +0000
Message-ID: <444625.rc2365628118@nixpkgs.nixlore.dev>
In-Reply-To: <444625.patch.048be8abe937@nixpkgs.nixlore.dev>
References: <444625@nixpkgs.nixlore.dev> <444625.patch.048be8abe937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444625#discussion_r2365628118
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-camera/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-camera/package.nix
> @@ -0,0 +1,70 @@
> +{
> +  # Basic
> +  lib,
> +  melpaBuild,
> +  fetchFromGitHub,
> +  # Java Script dependency

nit: extra space
```suggestion
  # JavaScript dependency
```
