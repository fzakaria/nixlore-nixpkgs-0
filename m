From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chataigne: init at 1.9.24
Date: Wed, 06 Aug 2025 11:27:29 +0000
Message-ID: <429215.rc2256852666@nixpkgs.nixlore.dev>
In-Reply-To: <429215.rc2255114820@nixpkgs.nixlore.dev>
References: <429215@nixpkgs.nixlore.dev> <429215.rc2255114820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429215#discussion_r2256852666
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chataigne/update.sh b/pkgs/by-name/ch/chataigne/update.sh
> @@ -0,0 +1,42 @@
> [...]
> +if [[ "$currentVersion" = "$version" ]]; then
> +    echo >&2 '=== No version change. Skipping!'
> +    exit 0
> +fi
> +
> +echo >&2 '=== Updating package.nix ...'
> +
> +# TODO: recommend this to zoom-us maintainer instead of prefetch and --system

> It might be related to the fact that zoom versions differ across platforms.

Oh yeah it's probably that.
