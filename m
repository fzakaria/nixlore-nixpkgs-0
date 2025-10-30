From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.locust: 2.37.14 -> 2.42.1 (incl. upgrades of dependencies)
Date: Thu, 30 Oct 2025 22:27:08 +0000
Message-ID: <457006.rc2479672525@nixpkgs.nixlore.dev>
In-Reply-To: <457006.patch.fa73a6ee9176@nixpkgs.nixlore.dev>
References: <457006@nixpkgs.nixlore.dev> <457006.patch.fa73a6ee9176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457006#discussion_r2479672525
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-socketio/default.nix b/pkgs/development/python-modules/python-socketio/default.nix
> @@ -56,6 +58,8 @@ buildPythonPackage rec {
>      pytest7CheckHook
>      uvicorn
>      simple-websocket
> +    redis
> +    valkey
>    ]

```suggestion
    pytest-asyncio
  ]
```
