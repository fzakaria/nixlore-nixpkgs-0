From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unifiled: modernize and migrate to pyproject
Date: Fri, 22 May 2026 17:12:34 +0000
Message-ID: <522863.rc3290086024@nixpkgs.nixlore.dev>
In-Reply-To: <522863.patch.2f288744b2ea@nixpkgs.nixlore.dev>
References: <522863@nixpkgs.nixlore.dev> <522863.patch.2f288744b2ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522863#discussion_r3290086024
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unifiled/default.nix b/pkgs/development/python-modules/unifiled/default.nix
> @@ -4,27 +4,28 @@
> [...]
> +
> +  dependencies = [
>      requests
>      urllib3
>    ];
>  
> -  # Project doesn't have any tests
> -  doCheck = false;

It looks like that the project still has no tests.
