From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.beets: plugin improvements
Date: Thu, 16 Jul 2026 12:29:03 +0000
Message-ID: <541746.rc3595387526@nixpkgs.nixlore.dev>
In-Reply-To: <541746.rc3595138752@nixpkgs.nixlore.dev>
References: <541746@nixpkgs.nixlore.dev> <541746.rc3595138752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541746#discussion_r3595387526
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
> @@ -524,39 +525,40 @@ buildPythonPackage (finalAttrs: {
> [...]
> +                });
> +          in
> +          {
> +            "with-single-plugin-${pluginName}" = beetsWithSinglePlugin;
> +            "single-plugin-${pluginName}" = runCommand "beets-single-plugin-${pluginName}-test" { } ''
>                set -euo pipefail
>                export HOME=$(mktemp -d)
>                export PATH=${lib.makeBinPath pluginAttrs.wrapperBins}:$PATH

FIxed.
