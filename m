From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lute: init at 1.0.0
Date: Tue, 09 Jun 2026 20:50:56 +0000
Message-ID: <511134.rc3383765136@nixpkgs.nixlore.dev>
In-Reply-To: <511134.patch.6cd2088d0019@nixpkgs.nixlore.dev>
References: <511134@nixpkgs.nixlore.dev> <511134.patch.6cd2088d0019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511134#discussion_r3383765136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lute/package.nix b/pkgs/by-name/lu/lute/package.nix
> @@ -0,0 +1,172 @@
> [...]
> +    # NOTE: the lute-tests binary has to be run from lute source root
> +    ninja tests/lute-tests
> +    pushd ..
> +    $OLDPWD/tests/lute-tests
> +    popd
> +
> +    # run the Standard Library tests
> +    pushd ..

Why do we popd and pushd here again?
