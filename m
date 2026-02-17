From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: set pname and version
Date: Tue, 17 Feb 2026 19:51:33 +0000
Message-ID: <487791.c3916769762@nixpkgs.nixlore.dev>
In-Reply-To: <487791@nixpkgs.nixlore.dev>
References: <487791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487791#issuecomment-3916769762
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was closed as part of #491479, which fixed `treefmt.withConfig` to define a pname instead of a name. Thanks for bringing the issue to our attention and proposing a solution.

As @jopejoe1 correctly [pointed out](https://github.com/NixOS/nixpkgs/pull/487791#issuecomment-3891624653), we were already using treefmt's version. Therefore, we've decided to postpone the discussion of _which_ version makes the most sense semantically for another day.
