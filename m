From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: do not attempt to show def-value in `_module.check` error
Date: Fri, 02 Oct 2026 19:13:40 +0000
Message-ID: <569232.c5959635887@nixpkgs.nixlore.dev>
In-Reply-To: <569232@nixpkgs.nixlore.dev>
References: <569232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569232#issuecomment-5959635887
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch, those comments were added in the first commit (when they were true) and I forgot to clean them up in the second commit. I reviewed commit-by-commit so didn't notice.

Tbh I initially planned to do two commits, to prove to myself that this was fixing the reported issue. The actual change ended up fairly simple and self-evident, so it can probably just be one commit without TDD pattern.

Thanks for the review!
