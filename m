From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wasmer: 5.0.4 -> 7.1.0, add v8 support
Date: Fri, 15 May 2026 15:57:11 +0000
Message-ID: <516705.c4461288334@nixpkgs.nixlore.dev>
In-Reply-To: <516705@nixpkgs.nixlore.dev>
References: <516705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516705#issuecomment-4461288334
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao could you take another look at this?

btw, [upstream recently merged](https://github.com/wasmerio/wasmer/pull/6581/) a nix packaging update I authored that uses 2 `cargo build` calls (one for the CLI, one for C-API) as opposed to using the Makefile
We could mirror that approach here and drop the Makefile workarounds, let me know if you'd like me to update it to that
