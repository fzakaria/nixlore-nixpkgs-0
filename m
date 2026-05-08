From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.buildLuarocksPackages: build package BEFORE testing package
Date: Fri, 08 May 2026 09:04:31 +0000
Message-ID: <448444.c4405163674@nixpkgs.nixlore.dev>
In-Reply-To: <448444@nixpkgs.nixlore.dev>
References: <448444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448444#issuecomment-4405163674
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, Lux (`lx test`) will build packages before running tests, so if we switch to Lux as a backend for building/testing Lua packages, this issue will be resolved.
Most luarocks packages don't come a `lux.lock`, but there should be nothing preventing us from using Lux to build those too.
The only thing I can think of that might still be missing in Lux is the ability to set it up (and the `lux.loader`) to find packages in multiple install trees.

@teto what do you think, shall we start experimenting with a switch to Lux soon?
