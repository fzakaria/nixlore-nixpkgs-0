From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workerd: init at 1.20261022.1
Date: Mon, 23 Nov 2026 19:10:55 +0000
Message-ID: <578422.rc4670663595@nixpkgs.nixlore.dev>
In-Reply-To: <578422.rc4647932932@nixpkgs.nixlore.dev>
References: <578422@nixpkgs.nixlore.dev> <578422.rc4647932932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578422#discussion_r4670663595
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/workerd/update.sh b/pkgs/by-name/wo/workerd/update.sh
> @@ -0,0 +1,27 @@
> [...]
> +#! nix-shell -i bash -p gnused nix nodejs
> +
> +set -euo pipefail
> +cd "$(dirname "${BASH_SOURCE[0]}")"
> +
> +version=$(npm view workerd version)
> +
> +if [[ "$UPDATE_NIX_OLD_VERSION" == "$version" ]]; then

nice catch!
