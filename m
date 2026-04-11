From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] music-assistant: 2.7.11 -> 2.8.4
Date: Sat, 11 Apr 2026 18:32:19 +0000
Message-ID: <503933.rc3068403354@nixpkgs.nixlore.dev>
In-Reply-To: <503933.rc3034054254@nixpkgs.nixlore.dev>
References: <503933@nixpkgs.nixlore.dev> <503933.rc3034054254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503933#discussion_r3068403354
X-GitHub-Login: emilylange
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

This is not accurate. We did not "forget to update it". As a maintainer of `aiosendspin`, I would like to wait some more, before we go back to #478342 and https://github.com/NixOS/nixpkgs/pull/494989#issuecomment-3975553523.

I am still not convinced that `aiosendspin` is stable enough for all the noise it would otherwise create.
