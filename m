From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brioche: init at 0.1.6
Date: Sun, 04 Jan 2026 22:07:46 +0000
Message-ID: <471659.rc2659961124@nixpkgs.nixlore.dev>
In-Reply-To: <471659.rc2628963561@nixpkgs.nixlore.dev>
References: <471659@nixpkgs.nixlore.dev> <471659.rc2628963561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471659#discussion_r2659961124
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brioche/update-librusty.sh b/pkgs/by-name/br/brioche/update-librusty.sh
> @@ -0,0 +1,47 @@
> +#!/usr/bin/env nix-shell

It turns out that most packages don't need the `librusty_v8` package, but only its sources. That's why I'm not sure we can have it as a dedicated package in nixpkgs.

Do you think we should block on this?
