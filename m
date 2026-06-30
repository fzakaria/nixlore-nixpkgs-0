From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update treesitter org and org-nvim grammars to maintained fork
Date: Tue, 30 Jun 2026 16:46:02 +0000
Message-ID: <530059.c4845878949@nixpkgs.nixlore.dev>
In-Reply-To: <530059@nixpkgs.nixlore.dev>
References: <530059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530059#issuecomment-4845878949
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should be a `warn` before a `throw` and usually sets have their own aliases outside of of top-level for child packages of a set, but I don't see that implemented for tree-sitter, yet. I can add `aliases` support like we do in some other package sets.

Makes sense. You want me to wait til you get the aliases addition in nixpkgs or just update both grammars then drop org-nvim in another PR?
