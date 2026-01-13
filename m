From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snell: add updateScript
Date: Tue, 13 Jan 2026 10:26:47 +0000
Message-ID: <479289.rc2685781770@nixpkgs.nixlore.dev>
In-Reply-To: <479289.rc2684820547@nixpkgs.nixlore.dev>
References: <479289@nixpkgs.nixlore.dev> <479289.rc2684820547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479289#discussion_r2685781770
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snell/update.sh b/pkgs/by-name/sn/snell/update.sh
> @@ -0,0 +1,33 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl

Adding nix here does nothing. How would someone without use the nix-shell?
