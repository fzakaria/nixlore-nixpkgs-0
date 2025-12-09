From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter-grammars.tree-sitter-slint: init tree-sitter-slint
Date: Tue, 09 Dec 2025 15:42:23 +0000
Message-ID: <433440.c3632929702@nixpkgs.nixlore.dev>
In-Reply-To: <433440@nixpkgs.nixlore.dev>
References: <433440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433440#issuecomment-3632929702
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there are even more than that, as it's per editor (editor wants a specific version of the grammar that matches their treesitter queries and so on). But I think we should define editor's specific grammar as overrides of the top-level one so this PR is a step in that direction. Merging ty.
