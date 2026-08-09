From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] kdePackages.kdenlive: add darwin support
Date: Sun, 09 Aug 2026 05:23:24 +0000
Message-ID: <550592.rc3742742060@nixpkgs.nixlore.dev>
In-Reply-To: <550592.patch.c097e927743b@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev> <550592.patch.c097e927743b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592#discussion_r3742742060
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/lib/darwin-bundle-hook.sh b/pkgs/kde/lib/darwin-bundle-hook.sh
> @@ -0,0 +1,42 @@
> +# shellcheck shell=bash
> +# shellcheck disable=SC2154
> +
> +fixDarwinBundles() {

Going to need someone with more Darwin expertise than me here
