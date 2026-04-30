From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codex-acp: 0.9.2 -> 0.12.0
Date: Thu, 30 Apr 2026 08:45:54 +0000
Message-ID: <510691.rc3166696435@nixpkgs.nixlore.dev>
In-Reply-To: <510691.rc3157714092@nixpkgs.nixlore.dev>
References: <510691@nixpkgs.nixlore.dev> <510691.rc3157714092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510691#discussion_r3166696435
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex-acp/update.sh b/pkgs/by-name/co/codex-acp/update.sh
> @@ -0,0 +1,188 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p bash cacert common-updater-scripts coreutils curl gnutar jq nix nix-update python3

Applied in `8927ac98ffb6`, and also dropped `python3` after replacing the helper snippets with `sed`/`awk`.
