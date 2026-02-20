From: "MichaelXavier" <MichaelXavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pi-coding-agent: init at 0.58.3
Date: Fri, 20 Feb 2026 03:07:34 +0000
Message-ID: <486230.rc2831136727@nixpkgs.nixlore.dev>
In-Reply-To: <486230.rc2755806909@nixpkgs.nixlore.dev>
References: <486230@nixpkgs.nixlore.dev> <486230.rc2755806909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486230#discussion_r2831136727
X-GitHub-Login: MichaelXavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pi-coding-agent/update.sh b/pkgs/by-name/pi/pi-coding-agent/update.sh
> @@ -0,0 +1,15 @@
> +#!/usr/bin/env nix
> +#!nix shell --ignore-environment .#cacert .#nodejs .#git .#nix-update .#nix .#gnused .#findutils .#bash --command bash

I don't think there is one.
