From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.eaf-file-manager: init at 0-unstable-2025-03-23
Date: Sat, 20 Sep 2025 13:21:42 +0000
Message-ID: <444628.rc2365628488@nixpkgs.nixlore.dev>
In-Reply-To: <444628.patch.b43e5eab77b6@nixpkgs.nixlore.dev>
References: <444628@nixpkgs.nixlore.dev> <444628.patch.b43e5eab77b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444628#discussion_r2365628488
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-file-manager/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-file-manager/package.nix
> @@ -0,0 +1,79 @@
> +{
> +  # Basic
> +  lib,
> +  melpaBuild,
> +  fetchFromGitHub,
> +  # Dependencies
> +  fd,
> +  # Java Script dependency

nit: extra space
```suggestion
  # JavaScript dependency
```
