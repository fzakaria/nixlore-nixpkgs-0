From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bugwarrior: 1.8.0 -> 2.0.0
Date: Sat, 06 Dec 2025 19:25:19 +0000
Message-ID: <465130.rc2595339692@nixpkgs.nixlore.dev>
In-Reply-To: <465130.patch.ad6e7926d1ca@nixpkgs.nixlore.dev>
References: <465130@nixpkgs.nixlore.dev> <465130.patch.ad6e7926d1ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465130#discussion_r2595339692
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bugwarrior/default.nix b/pkgs/development/python-modules/bugwarrior/default.nix
> @@ -4,65 +4,64 @@
> [...]
> -    pyxdg
> -    future
>      jira
> +    offtrac
>    ];
> 
> -  # for the moment oauth2client <4.0.0 and megaplan>=1.4 are missing for running the test suite.
> +  # for the moment oauth2client <4.0.0 is missing for running the test suite.

Can you disable the tests that require oauth2client?
