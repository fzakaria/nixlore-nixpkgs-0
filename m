From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fluxcd: 2.9.6 -> 2.10.0, update maintainers, rec to finalAttrs, fix update script
Date: Sat, 31 Oct 2026 10:28:18 +0000
Message-ID: <581077.rc4431403377@nixpkgs.nixlore.dev>
In-Reply-To: <581077.patch.563d805a0568@nixpkgs.nixlore.dev>
References: <581077@nixpkgs.nixlore.dev> <581077.patch.563d805a0568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581077#discussion_r4431403377
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluxcd/update.sh b/pkgs/by-name/fl/fluxcd/update.sh
> @@ -5,10 +5,13 @@ set -eu -o pipefail
>  set -x
>  
>  # Compute the relative dir of the update script
> -SCRIPT_DIR="$(cd -- "$(dirname "$0")" >/dev/null 2>&1; pwd -P)"
> +SCRIPT_DIR="$(

Not a blocker, and we can do that in a follow up PR, but I'm wondering if this script is still necessary. Maybe a newer version of the nixpkgs updater already supports this use case?
