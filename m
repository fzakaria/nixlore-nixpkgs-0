From: "thattemperature" <thattemperature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dashscope: 1.25.9 -> 1.26.6
Date: Sat, 08 Aug 2026 14:55:23 +0000
Message-ID: <550380.rc3740906587@nixpkgs.nixlore.dev>
In-Reply-To: <550380.rc3739970271@nixpkgs.nixlore.dev>
References: <550380@nixpkgs.nixlore.dev> <550380.rc3739970271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550380#discussion_r3740906587
X-GitHub-Login: thattemperature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dashscope/default.nix b/pkgs/development/python-modules/dashscope/default.nix
> @@ -11,21 +11,29 @@
> [...]
> +  httpx-sse,
>    # Test
>    pytestCheckHook,
> +  pytest-asyncio,
> +  pydantic,
> +  tenacity,
> +  pyyaml,
>    tiktoken,

okay
