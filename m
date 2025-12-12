From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-scripts: migrate to by-name
Date: Fri, 12 Dec 2025 07:25:17 +0000
Message-ID: <467970.rc2613202962@nixpkgs.nixlore.dev>
In-Reply-To: <467970.patch.c727b0f381e5@nixpkgs.nixlore.dev>
References: <467970@nixpkgs.nixlore.dev> <467970.patch.c727b0f381e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467970#discussion_r2613202962
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-prefetch-darcs/nix-prefetch-darcs.sh b/pkgs/by-name/ni/nix-prefetch-darcs/nix-prefetch-darcs.sh
> @@ -0,0 +1,185 @@
> +#!/usr/bin/env bash

The prior `#!/bin/sh` was correct as this script is already POSIX-compliant. It doesn’t require the overhead of Bash. See: #462164.
