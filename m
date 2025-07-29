From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 0.3.58 -> 0.3.80
Date: Tue, 29 Jul 2025 15:52:06 +0000
Message-ID: <429273.c3133119214@nixpkgs.nixlore.dev>
In-Reply-To: <429273@nixpkgs.nixlore.dev>
References: <429273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429273#issuecomment-3133119214
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you clone the `sst/opencode` repo, move to `./opencode` and make `bun i --frozen-lockfile` there isn't an issue:

Try installing the node modules with `bun i --filter=opencode`, then run `opencode` using `bun run packages/opencode/src/index.ts`. This should result in a missing dependency error.
