From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flet-client-flutter: 0.80.0 -> 0.85.3
Date: Sun, 19 Jul 2026 17:00:58 +0000
Message-ID: <540737.rc3610979066@nixpkgs.nixlore.dev>
In-Reply-To: <540737.patch.796d9b532da6@nixpkgs.nixlore.dev>
References: <540737@nixpkgs.nixlore.dev> <540737.patch.796d9b532da6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540737#discussion_r3610979066
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flet/default.nix b/pkgs/development/python-modules/flet/default.nix
> @@ -37,56 +26,44 @@ buildPythonPackage rec {
> [...]
> -    uvicorn
> -    watchdog
> -    websocket-client
> -    websockets
>    ];
>  
> +  postPatch = ''
> +        # Pin versions set by CI for release builds.

Intendation is wrong here.
