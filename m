From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apacheKafka: Add update script
Date: Fri, 13 Mar 2026 07:38:39 +0000
Message-ID: <499399.rc2929595910@nixpkgs.nixlore.dev>
In-Reply-To: <499399.patch.d2b2dd07efda@nixpkgs.nixlore.dev>
References: <499399@nixpkgs.nixlore.dev> <499399.patch.d2b2dd07efda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499399#discussion_r2929595910
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/apache-kafka/update.sh b/pkgs/servers/apache-kafka/update.sh
> @@ -0,0 +1,66 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq nix

Is there a doc describing which deps are present when nix-update is run and which aren't? I'm wondering if eg. gnused, gnugrep, ... ought to be here? It runs just fine for me, so just a question 👍
