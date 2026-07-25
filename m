From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.udatetime: migrate to pyproject
Date: Sat, 25 Jul 2026 16:22:07 +0000
Message-ID: <545642.rc3650519347@nixpkgs.nixlore.dev>
In-Reply-To: <545642.patch.e38f367e6a85@nixpkgs.nixlore.dev>
References: <545642@nixpkgs.nixlore.dev> <545642.patch.e38f367e6a85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545642#discussion_r3650519347
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/udatetime/default.nix b/pkgs/development/python-modules/udatetime/default.nix
> @@ -2,18 +2,24 @@
> [...]
> +    inherit (finalAttrs) version;
>      hash = "sha256-sQvFVwaZpDinLitaZOdr2MKO4779FvIJOHpVB/oLgwE=";
>    };
>  
> +  build-system = [ setuptools ];
> +
>    # tests not included on pypi
>    doCheck = false;

There is a test file with a few tests 👀

https://github.com/freach/udatetime/blob/master/test/test_udatetime.py

https://github.com/user-attachments/assets/4cf36967-eb66-4a76-8d0e-8a85f264fa10
