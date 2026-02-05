From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luarocks-build-rust-mlua: 0.2.5-1 -> 0.2.7-1
Date: Thu, 05 Feb 2026 18:35:56 +0000
Message-ID: <487352.c3855465714@nixpkgs.nixlore.dev>
In-Reply-To: <487352@nixpkgs.nixlore.dev>
References: <487352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487352#issuecomment-3855465714
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Failures appear lua55 specific, these packages all fail in master for lua55 but the error is different now.
> 
> The lua55 feature has to be added to the upstream Cargo manifests:
> 
>     * [feat: support Lua 5.5 lumen-oss/toml-edit.lua#49](https://github.com/lumen-oss/toml-edit.lua/pull/49)
> 
> 
> Will look into the other ones later.

Ah, makes sense. Thanks
