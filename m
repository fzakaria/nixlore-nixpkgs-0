From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] music-assistant: 2.7.11 -> 2.8.4
Date: Fri, 03 Apr 2026 19:15:09 +0000
Message-ID: <503933.rc3034054254@nixpkgs.nixlore.dev>
In-Reply-To: <503933.patch.33d78b9e276a@nixpkgs.nixlore.dev>
References: <503933@nixpkgs.nixlore.dev> <503933.patch.33d78b9e276a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503933#discussion_r3034054254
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

Even if `sendspin` has some tests now, I don't believe we want the auto updates back just now.
