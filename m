From: "i796" <i796@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pyrate-limiter (dependency)
Date: Fri, 07 Nov 2025 15:43:20 +0000
Message-ID: <458830.c3503276848@nixpkgs.nixlore.dev>
In-Reply-To: <458830@nixpkgs.nixlore.dev>
References: <458830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458830#issuecomment-3503276848
X-GitHub-Login: i796
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me, this actually just hangs:
> 
> ```
> ============================= test session starts ==============================
> platform linux -- Python 3.13.8, pytest-8.4.2, pluggy-1.6.0
> rootdir: /build/source
> configfile: pyproject.toml
> plugins: asyncio-1.1.0, xdist-3.8.0
> asyncio: mode=Mode.AUTO, asyncio_default_fixture_loop_scope=function, asyncio_default_test_loop_scope=function
> 32 workers [613 items]   m
> ........................................................................ [ 11%]
> .........................FF............................................. [ 23%]
> ......................................................F................. [ 35%]
> ........................................................................ [ 46%]
> ........................................................................ [ 58%]
> ........................................................................ [ 70%]
> ................F....................................................... [ 82%]
> ........................................................................ [ 93%]
> ```
> 
> I don't know how to tell what test this is actually hanging on.

same for me
