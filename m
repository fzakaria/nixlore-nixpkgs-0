From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastmail-desktop: 1.0.0 -> 1.0.3, add linux support
Date: Tue, 28 Oct 2025 22:27:37 +0000
Message-ID: <453579.rc2471225984@nixpkgs.nixlore.dev>
In-Reply-To: <453579.patch.92e6ad6fc872@nixpkgs.nixlore.dev>
References: <453579@nixpkgs.nixlore.dev> <453579.patch.92e6ad6fc872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453579#discussion_r2471225984
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastmail-desktop/update.sh b/pkgs/by-name/fa/fastmail-desktop/update.sh
> @@ -0,0 +1,42 @@
> [...]
> +#! nix-shell -i bash --pure -p cacert curl jq nix
> +
> +set -euo pipefail
> +
> +cd "$(readlink -e "$(dirname "${BASH_SOURCE[0]}")")"
> +
> +x86_64_linux_version=$(curl https://flathub.org/api/v2/compat/apps/com.fastmail.Fastmail | jq -r ".currentReleaseVersion")
> +x86_64_linux_url="https://dl.fastmailcdn.com/desktop/production/linux/x64/Fastmail-1.0.2.AppImage"

The version number should be substituted here
