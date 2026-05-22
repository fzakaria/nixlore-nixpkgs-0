From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.unicodecsv: modernize and migrate to pyproject
Date: Fri, 22 May 2026 15:09:07 +0000
Message-ID: <522859.rc3289325015@nixpkgs.nixlore.dev>
In-Reply-To: <522859.rc3288604586@nixpkgs.nixlore.dev>
References: <522859@nixpkgs.nixlore.dev> <522859.rc3288604586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522859#discussion_r3289325015
X-GitHub-Login: SandaruKasa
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

Apparently not, removed it
