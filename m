From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snell: add updateScript
Date: Tue, 13 Jan 2026 04:54:30 +0000
Message-ID: <479289.rc2684820547@nixpkgs.nixlore.dev>
In-Reply-To: <479289@nixpkgs.nixlore.dev>
References: <479289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479289#discussion_r2684820547
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snell/update.sh b/pkgs/by-name/sn/snell/update.sh
> @@ -0,0 +1,33 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl

```suggestion
#!nix-shell -i bash -p curl nix
```
