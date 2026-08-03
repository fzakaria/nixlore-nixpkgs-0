From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flet-client-flutter: 0.80.0 -> 0.85.3
Date: Mon, 03 Aug 2026 11:12:59 +0000
Message-ID: <540737.rc3703389049@nixpkgs.nixlore.dev>
In-Reply-To: <540737.rc3610979066@nixpkgs.nixlore.dev>
References: <540737@nixpkgs.nixlore.dev> <540737.rc3610979066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540737#discussion_r3703389049
X-GitHub-Login: lucasew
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

that kind of broke formatting
