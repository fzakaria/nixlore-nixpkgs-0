From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: Package `fennel` separately from luarocks packages, replacing `luaPackages.fennel`
Date: Wed, 14 Oct 2026 00:21:44 +0000
Message-ID: <572037.r5511415840@nixpkgs.nixlore.dev>
In-Reply-To: <572037@nixpkgs.nixlore.dev>
References: <572037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572037#pullrequestreview-5511415840
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for taking this on. Packaging fennel on its own makes sense now that upstream has stopped publishing to LuaRocks.

On your open question: I built the dependents at 07099d1 (x86_64-linux). `deps-fnl` works, but `fnlfmt` and `fennel-ls` fail without the propagated `lua`. The inline fixes also move both off their bundled fennel copies.
