From: "vendion" <vendion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vimplugin-go.nvim
Date: Wed, 07 Jan 2026 13:07:19 +0000
Message-ID: <476883.c3718784613@nixpkgs.nixlore.dev>
In-Reply-To: <476883@nixpkgs.nixlore.dev>
References: <476883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476883#issuecomment-3718784613
X-GitHub-Login: vendion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there an easy way to test this? I'm using Nixvim which has its own lock file for the nixpkgs repo so I don't know if I would have to wait for this to get merged here then pulled down by the Nixvim maintainers.

Also for the fuzzy finder I think the build hook is needed to build the `fzy` binary. https://github.com/ray-x/guihua.lua/tree/master/lua/fzy
