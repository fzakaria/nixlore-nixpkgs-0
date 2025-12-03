From: "sybereal" <sybereal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vimPlugins.nvim-spectre
Date: Wed, 03 Dec 2025 15:52:15 +0000
Message-ID: <464899.c3607535481@nixpkgs.nixlore.dev>
In-Reply-To: <464899@nixpkgs.nixlore.dev>
References: <464899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464899#issuecomment-3607535481
X-GitHub-Login: sybereal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe I am experiencing the same issue trying to build https://github.com/Joakker/lua-json5 on Darwin. Inspecting the linker command in `nix log`, the `-undefined dynamic_lookup` is missing from the linker invocation.

According to my `flake.lock`'s history, f6b44b2401525650256b977063dbcf830f762369 was still good, so I'll investigate what changed between then and now.
