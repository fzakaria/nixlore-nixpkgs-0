From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.types.nullOr: implement v2 check & merge
Date: Fri, 29 May 2026 21:04:00 +0000
Message-ID: <525519.c4579859027@nixpkgs.nixlore.dev>
In-Reply-To: <525519@nixpkgs.nixlore.dev>
References: <525519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525519#issuecomment-4579859027
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@llakala pointed out [on matrix](https://matrix.to/#/!wfudwzqQUiJYJnqfSY:nixos.org/$G0PHyGBBlSSRviDZgkzYqun-LZzRsbmqSQg3IRW-d6M?via=nixos.org&via=matrix.org&via=nixos.dev) that some NixOS option types will trip up on https://github.com/NixOS/nixpkgs/pull/454964 with this PR. I guess that's likely to be true _every_ time we upgrade a type to v2 checkAndMerge.

Since it's only a warning and potentially lax type-specific `check`s, I don't think it's the end of the world for this PR not to catch and fix all cases. Hopefully affected module maintainers can find this PR via this cross-reference.
