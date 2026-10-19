From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mihomo-tui: init at 0.6.0
Date: Mon, 19 Oct 2026 19:57:18 +0000
Message-ID: <547113.rc4318219403@nixpkgs.nixlore.dev>
In-Reply-To: <547113.patch.c7c44ee0eb8b@nixpkgs.nixlore.dev>
References: <547113@nixpkgs.nixlore.dev> <547113.patch.c7c44ee0eb8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547113#discussion_r4318219403
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mihomo-tui/update.sh b/pkgs/by-name/mi/mihomo-tui/update.sh
> @@ -0,0 +1,21 @@
> [...]
> +#!nix-shell -i bash -p curl jq nix-update
> +
> +set -euo pipefail
> +
> +scriptDir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
> +
> +release="$(
> +  curl -fsSL \

```suggestion
  curl -fsSL ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
```
