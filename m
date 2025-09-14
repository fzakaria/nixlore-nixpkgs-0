From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-job: init at 0.3.0
Date: Sun, 14 Sep 2025 23:53:28 +0000
Message-ID: <438378.rc2347656055@nixpkgs.nixlore.dev>
In-Reply-To: <438378.patch.96c041100901@nixpkgs.nixlore.dev>
References: <438378@nixpkgs.nixlore.dev> <438378.patch.96c041100901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438378#discussion_r2347656055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicle-job/update.sh b/pkgs/by-name/ra/radicle-job/update.sh
> @@ -0,0 +1,5 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p coreutils gnugrep common-updater-scripts nix-update
> +
> +version=$(list-git-tags | grep -oP '^releases/v\K\d+\.\d+\.\d+$' | sort -rV | head -1)

How is that supposed to work? list-git-tags of the src?
