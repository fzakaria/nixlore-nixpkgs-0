From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: remove tlType, make tlDeps into a function
Date: Mon, 23 Mar 2026 19:44:58 +0000
Message-ID: <502036.c4113258247@nixpkgs.nixlore.dev>
In-Reply-To: <502036@nixpkgs.nixlore.dev>
References: <502036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502036#issuecomment-4113258247
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will update the PR to not require a `.tex` output

Done. You can now `texlive.combine` packages that have no `.tex` output. Better example is `mftrace` since it has no meaningful `.tex` output, but it pulls dependencies via `tlDeps`. In the meanwhile, I am trying to patch auto-multiple-choice so that it works on Darwin.
