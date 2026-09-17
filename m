From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: compute LUA_PATH/LUA_CPATH used in makeWrapper with Nix directly
Date: Thu, 17 Sep 2026 14:11:53 +0000
Message-ID: <564206.c5715798208@nixpkgs.nixlore.dev>
In-Reply-To: <564206@nixpkgs.nixlore.dev>
References: <564206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564206#issuecomment-5715798208
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lua.pkgs.luaLib.luaPathList` is not actually correct and I would rather move away from it. It dose not respect per-interpreter values, like `;;` did. Please dont merge yet. Can we bypass the makeWrapper warning somehow ? what about the shell wrapper ?
