From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apacheKafka: Add update script
Date: Fri, 13 Mar 2026 09:20:46 +0000
Message-ID: <499399.rc2930012221@nixpkgs.nixlore.dev>
In-Reply-To: <499399.rc2929595910@nixpkgs.nixlore.dev>
References: <499399@nixpkgs.nixlore.dev> <499399.rc2929595910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499399#discussion_r2930012221
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/apache-kafka/update.sh b/pkgs/servers/apache-kafka/update.sh
> @@ -0,0 +1,66 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq nix

This does seem to be missing from `nixpkgs`... in this case I just took the initial inspiration from the `clickhouse` package.
