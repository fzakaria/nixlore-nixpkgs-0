From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.luafilesystem: 1.8.0 -> 1.9.0
Date: Wed, 28 Jan 2026 20:01:24 +0000
Message-ID: <484662.c3813601924@nixpkgs.nixlore.dev>
In-Reply-To: <484662@nixpkgs.nixlore.dev>
References: <484662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484662#issuecomment-3813601924
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the real error:

```
Lua 5.5.0  Copyright (C) 1994-2025 Lua.org, PUC-Rio
> require('lfs')
error loading module 'lfs' from file '/nix/store/v1vzcy780zpsdahjq1fj6khb46jnxwm5-lua-5.5.0-env/lib/lua/5.5/lfs.so':
        dynamic libraries not enabled; check your Lua installation
stack traceback:
        [C]: in ?
        [C]: in global 'require'
        stdin:1: in main chunk
        [C]: in ?
> 
```

This only happens with Lua 5.5.
