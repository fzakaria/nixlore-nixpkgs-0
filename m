From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: skip extent test with profiling enabled
Date: Mon, 13 Jul 2026 20:21:21 +0000
Message-ID: <540203.c4962319570@nixpkgs.nixlore.dev>
In-Reply-To: <540203@nixpkgs.nixlore.dev>
References: <540203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540203#issuecomment-4962319570
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy it is deterministic but I think the clue is that jemalloc itself was not affected, its rust derivation was. (It's overrideAttrs...)
