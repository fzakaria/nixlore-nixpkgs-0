From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.unicodecsv: modernize and migrate to pyproject
Date: Fri, 22 May 2026 13:14:17 +0000
Message-ID: <522859.rc3288604586@nixpkgs.nixlore.dev>
In-Reply-To: <522859.patch.42d349298a74@nixpkgs.nixlore.dev>
References: <522859@nixpkgs.nixlore.dev> <522859.patch.42d349298a74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522859#discussion_r3288604586
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unicodecsv/default.nix b/pkgs/development/python-modules/unicodecsv/default.nix
> @@ -2,18 +2,21 @@
> [...]
> +    inherit (finalAttrs) pname version;
>      sha256 = "1z7pdwkr6lpsa7xbyvaly7pq3akflbnz8gq62829lr28gl1hi301";
>    };
>  
> +  build-system = [ setuptools ];
> +
>    # ImportError: No module named runtests
>    doCheck = false;

Please check whether this still holds too!
