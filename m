From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdarr: 2.58.02 -> 2.66.01
Date: Thu, 26 Mar 2026 20:41:36 +0000
Message-ID: <495458.rc2997560300@nixpkgs.nixlore.dev>
In-Reply-To: <495458.patch.eeffabacd0ac@nixpkgs.nixlore.dev>
References: <495458@nixpkgs.nixlore.dev> <495458.patch.eeffabacd0ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495458#discussion_r2997560300
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tdarr/update-hashes.sh b/pkgs/tools/misc/tdarr/update-hashes.sh
> @@ -1,4 +1,5 @@
> -#!/usr/bin/env bash
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq nix unzip

```suggestion
#!nix-shell -i bash -p curl jq unzip
```
we already have that
