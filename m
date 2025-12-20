From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars: filter broken grammars
Date: Sat, 20 Dec 2025 14:41:11 +0000
Message-ID: <471954.c3677869232@nixpkgs.nixlore.dev>
In-Reply-To: <471954@nixpkgs.nixlore.dev>
References: <471954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471954#issuecomment-3677869232
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like neovim builds https://github.com/tris203/tree-sitter-razor, which (definitely as far as git history is concerned, but at first glance also in terms of actual code) is an entirely different implementation, not an updated version of the https://github.com/tree-sitter/tree-sitter-razor/ repo used by the tree-sitter package...

The repo we're using from nixpkgs ([tree-sitter/tree-sitter-razor](https://github.com/tree-sitter/tree-sitter-razor)) is marked as archived. So I imagine it would make sense for us to switch to the more-recently-modified namesake.
