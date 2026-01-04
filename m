From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ieda: add update script for r-ryantm
Date: Sun, 04 Jan 2026 08:22:41 +0000
Message-ID: <475512.rc2659497069@nixpkgs.nixlore.dev>
In-Reply-To: <475512.rc2659490971@nixpkgs.nixlore.dev>
References: <475512@nixpkgs.nixlore.dev> <475512.rc2659490971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475512#discussion_r2659497069
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ie/ieda/update.sh b/pkgs/by-name/ie/ieda/update.sh
> @@ -0,0 +1,26 @@
> [...]
> +
> +[ -z "$latestCommit" ] && { echo "Failed to fetch latest commit"; exit 1; }
> +[ -z "$commitDate" ] && { echo "Failed to fetch commit date"; exit 1; }
> +[ -z "$latestReleaseTag" ] && { echo "Failed to fetch release tag"; exit 1; }
> +
> +newVersion="$latestReleaseTag-unstable-$commitDate"
> +
> +if [ ! "$oldVersion" = "$newVersion" ]; then

Thank u! I removed this in newer pushed commit.
