From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] home-assistant: 2026.10.4 -> 2026.11.1
Date: Tue, 10 Nov 2026 20:07:46 +0000
Message-ID: <583840.rc4529920654@nixpkgs.nixlore.dev>
In-Reply-To: <583840.patch.0a3cc9656fab@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev> <583840.patch.0a3cc9656fab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840#discussion_r4529920654
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiovodafone/default.nix b/pkgs/development/python-modules/aiovodafone/default.nix
> @@ -15,22 +15,29 @@
> [...]
> +  pythonRelaxDeps = true;
> +
>    build-system = [ setuptools ];
>  
>    dependencies = [
>      aiohttp
>      beautifulsoup4
> -    cryptography

remove from arguments
