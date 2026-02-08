From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jj-fzf: 0.34.0 -> 0.37.0
Date: Sun, 08 Feb 2026 12:54:30 +0000
Message-ID: <484815.rc2779235999@nixpkgs.nixlore.dev>
In-Reply-To: <484815.patch.ae1db7caf2bd@nixpkgs.nixlore.dev>
References: <484815@nixpkgs.nixlore.dev> <484815.patch.ae1db7caf2bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484815#discussion_r2779235999
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jj/jj-fzf/nix-preflight.patch b/pkgs/by-name/jj/jj-fzf/nix-preflight.patch
> @@ -1,16 +1,16 @@
> [...]
> + 
>  -# == Jujutsu ==
> --__preflightish_require "0.34" jj --version --ignore-working-copy
> +-__preflightish_require "0.37" jj --version --ignore-working-copy
>  -
>  -# == fzf ==
> --__preflightish_require "0.65.2" fzf --version
> +-__preflightish_require "0.67.0" fzf --version

The patch should be regenerated or modified based on the upstream `preflight.sh` script in version 0.37.

This is because the upstream file already has the versions set to the patched versions.

See https://github.com/tim-janik/jj-fzf/blob/bdcaf09bf7463021bbd057d4e380eaece8180320/preflight.sh#L81-L85
