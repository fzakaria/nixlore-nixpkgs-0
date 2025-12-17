From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brioche: init at 0.1.6
Date: Wed, 17 Dec 2025 23:29:22 +0000
Message-ID: <471659.rc2628963561@nixpkgs.nixlore.dev>
In-Reply-To: <471659.patch.9f9d0e6402d3@nixpkgs.nixlore.dev>
References: <471659@nixpkgs.nixlore.dev> <471659.patch.9f9d0e6402d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471659#discussion_r2628963561
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brioche/update-librusty.sh b/pkgs/by-name/br/brioche/update-librusty.sh
> @@ -0,0 +1,47 @@
> +#!/usr/bin/env nix-shell

Same, maybe promote librusty_v8 to a top level package? How does the version compatibility situation look like?
