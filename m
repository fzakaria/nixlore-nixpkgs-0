From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morphe-desktop: init at 2.5.0
Date: Wed, 25 Nov 2026 01:06:31 +0000
Message-ID: <587727.rc4688793113@nixpkgs.nixlore.dev>
In-Reply-To: <587727.patch.251990c6c066@nixpkgs.nixlore.dev>
References: <587727@nixpkgs.nixlore.dev> <587727.patch.251990c6c066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587727#discussion_r4688793113
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/morphe-desktop/update.sh b/pkgs/by-name/mo/morphe-desktop/update.sh
> @@ -0,0 +1,105 @@
> [...]
> +# This script is written by Gemini 3.5 Flash-Lite and edited/verified by human.
> +
> +set -euo pipefail
> +
> +REPO="MorpheApp/morphe-desktop"
> +echo "Checking latest release for $REPO..."
> +
> +latest_release="$(curl --silent "https://api.github.com/repos/$REPO/releases/latest")"

This should optional take a GITHUB_TOKEN. see the bash pattern in other update scripts we are usually using
