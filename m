From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove unused let in definitions
Date: Wed, 18 Nov 2026 11:43:37 +0000
Message-ID: <478796.c6977566469@nixpkgs.nixlore.dev>
In-Reply-To: <478796@nixpkgs.nixlore.dev>
References: <478796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478796#issuecomment-6977566469
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've found a number of empty `let` blocks. There's no downside for keeping them but removing will result in larger diff because nixfmt will reformat the underlying attr.

I suspect it's worth removing them in another commit, so anyone looking at this can look at the current changes as-is, and separately look at the commit removing the `let` blocks that has the consequent reformatting (probably with whitespace disabled in that diff!).
