From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.types-lxml: 2026.01.01 -> 2026.02.16, add dependency
Date: Fri, 10 Apr 2026 07:41:45 +0000
Message-ID: <507572.rc3062870951@nixpkgs.nixlore.dev>
In-Reply-To: <507572.patch.d991fa47d2dc@nixpkgs.nixlore.dev>
References: <507572@nixpkgs.nixlore.dev> <507572.patch.d991fa47d2dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507572#discussion_r3062870951
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-revealtype-injector/default.nix b/pkgs/development/python-modules/pytest-revealtype-injector/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  build-system = [ hatchling ];
> +
> +  dependencies = [
> +    pytest
> +    schema
> +    typeguard
> +  ]
> +  ++ lib.optionals (pythonOlder "3.11") [ typing-extensions ];

This could be removed as only Python 3.13+ is supported on `master`.
