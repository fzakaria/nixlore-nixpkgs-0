From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.caio: 0.9.22 -> 0.9.25 (python 3.14 support)
Date: Mon, 12 Jan 2026 13:42:39 +0000
Message-ID: <478233.rc2682333355@nixpkgs.nixlore.dev>
In-Reply-To: <478233.rc2679894860@nixpkgs.nixlore.dev>
References: <478233@nixpkgs.nixlore.dev> <478233.rc2679894860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478233#discussion_r2682333355
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/caio/default.nix b/pkgs/development/python-modules/caio/default.nix
> @@ -1,36 +1,32 @@
> [...]
>  
>    nativeCheckInputs = [
> -    aiomisc
> -    (pytest-aiohttp.override { pytest-asyncio = pytest-asyncio_0; })
> -    pytest8_3CheckHook
> +    aiomisc-pytest
> +    # (pytest-aiohttp.override { pytest-asyncio = pytest-asyncio_0; })
> +    pytestCheckHook

Can you address this @sarahec please?
