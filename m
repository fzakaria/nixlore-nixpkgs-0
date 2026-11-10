From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] home-assistant: 2026.10.4 -> 2026.11.1
Date: Tue, 10 Nov 2026 20:06:49 +0000
Message-ID: <583840.rc4529910774@nixpkgs.nixlore.dev>
In-Reply-To: <583840.patch.d05ca56b3ca2@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev> <583840.patch.d05ca56b3ca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840#discussion_r4529910774
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiotractive/default.nix b/pkgs/development/python-modules/aiotractive/default.nix
> @@ -11,23 +11,26 @@
> [...]
>  
> -  pythonRelaxDeps = [ "orjson" ];
> +  pythonRelaxDeps = [
> +    "aiohttp"
> +    "orjson"
> +  ];
> +
> +  build-system = [ setuptools ];

Let's not move this.
