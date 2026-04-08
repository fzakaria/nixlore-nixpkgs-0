From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] music-assistant: 2.7.11 -> 2.8.4
Date: Wed, 08 Apr 2026 11:45:43 +0000
Message-ID: <503933.rc3051090478@nixpkgs.nixlore.dev>
In-Reply-To: <503933.rc3034054254@nixpkgs.nixlore.dev>
References: <503933@nixpkgs.nixlore.dev> <503933.rc3034054254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503933#discussion_r3051090478
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiosendspin/default.nix b/pkgs/development/python-modules/aiosendspin/default.nix
> @@ -44,19 +54,27 @@ buildPythonPackage rec {
> [...]
> +  ];
>  
>    pythonImportsCheck = [
>      "aiosendspin"
>    ];
>  
> -  # needs manual compat testing with music-assistant (sendspin provider)
> -  passthru.skipBulkUpdate = true; # nixpkgs-update: no auto update

We forgot to update it for a really long time because Mass did not update the minimum requirement. I would like to see if the next updates break it immediately, than we can put it back. 😅
