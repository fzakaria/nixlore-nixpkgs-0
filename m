From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dependi-lsp: init at 1.6.1
Date: Tue, 31 Mar 2026 11:39:34 +0000
Message-ID: <503698.c4162011037@nixpkgs.nixlore.dev>
In-Reply-To: <503698@nixpkgs.nixlore.dev>
References: <503698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503698#issuecomment-4162011037
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You've dropped your maintainer commit. You should have these two:
- `maintainers: add xBLACKICEx` with just the maintainer edit
- `dependi-lsp: init at 1.6.1` the package definition

You can `git restore --soft HEAD~1` to revert your one commit right now, then just commit the maintainer edit and after that commit a second time with the package.

> Do squash your commits into one please.

I was referring to the package init and package fix commits. My bad.
