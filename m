From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wokkel: fix build
Date: Fri, 10 Jul 2026 17:40:19 +0000
Message-ID: <540224.rc3560874163@nixpkgs.nixlore.dev>
In-Reply-To: <540224.patch.bd630414b131@nixpkgs.nixlore.dev>
References: <540224@nixpkgs.nixlore.dev> <540224.patch.bd630414b131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540224#discussion_r3560874163
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wokkel/default.nix b/pkgs/development/python-modules/wokkel/default.nix
> @@ -24,6 +24,10 @@ buildPythonPackage rec {
>      # Fixes compat with current-day twisted
>      # https://github.com/ralphm/wokkel/pull/32 with all the CI & doc changes excluded
>      ./0001-Remove-py2-compat.patch
> +
> +    # Fix test failure with Twisted >= 26
> +    # https://github.com/ralphm/wokkel/issues/33
> +    ./fix-test-for-twisted-26.patch

can you fetchpatch this from the debian repos?
