From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: remove by-name overrides (part 2)
Date: Sun, 25 Jan 2026 19:39:58 +0000
Message-ID: <483689.c3797139586@nixpkgs.nixlore.dev>
In-Reply-To: <483689@nixpkgs.nixlore.dev>
References: <483689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483689#issuecomment-3797139586
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bigger problem with Lua is that the interface stops making sense in some cases (LuaJIT is not a Lua 5.4 implementation, but a package might accept either as Lua). Although for many pins the pin is there _exactly_ because you need an implementation of a specific version's behaviour.

(Here, for example, RenPy change is absolutely a sacrifice of semantics in the name of a minor refactoring)
