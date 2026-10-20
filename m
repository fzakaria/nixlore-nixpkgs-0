From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxer-canary-bin: init at 2026.1113.44516
Date: Tue, 20 Oct 2026 17:59:41 +0000
Message-ID: <552820.rc4328404001@nixpkgs.nixlore.dev>
In-Reply-To: <552820.patch.1b95f1120af2@nixpkgs.nixlore.dev>
References: <552820@nixpkgs.nixlore.dev> <552820.patch.1b95f1120af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552820#discussion_r4328404001
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluxer-canary-bin/update.sh b/pkgs/by-name/fl/fluxer-canary-bin/update.sh
> @@ -0,0 +1,18 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq common-updater-scripts nix
> +set -euo pipefail
> +
> +while read -r system arch; do
> +  # api.fluxer.app/dl/... 302s here; see the comment in package.nix. -L is kept
> +  # as a safety net in case the final location moves again.

```suggestion
```
