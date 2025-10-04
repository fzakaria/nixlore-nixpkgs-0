From: "Nyxvectar" <Nyxvectar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init linux at 8.1.0.6021101 and darwin at 8.2.10
Date: Sat, 04 Oct 2025 02:56:30 +0000
Message-ID: <431371.rc2403683257@nixpkgs.nixlore.dev>
In-Reply-To: <431371.rc2402058835@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev> <431371.rc2402058835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371#discussion_r2403683257
X-GitHub-Login: Nyxvectar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dingtalk/update.sh b/pkgs/by-name/di/dingtalk/update.sh
> @@ -0,0 +1,65 @@
> [...]
> +#!nix-shell -i bash -p curl jq nix-prefetch
> +
> +set -euo pipefail
> +
> +cd "$(dirname "${BASH_SOURCE[0]}")"
> +
> +VERSION="7.6.45.5062501"
> +MAC_VERSION="8.0.11-49716301"

> Arm Mac: `dingtalk.com/mac/d/qd=mac-arm64`
> x86 Mac: `dingtalk.com/mac/d/`

I found there's two links point to the latest mac ver directly, linux doesn't have the same
