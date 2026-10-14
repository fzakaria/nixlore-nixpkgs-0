From: "dstengele" <dstengele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bookorbit: 3.2.0 -> 3.4.0
Date: Wed, 14 Oct 2026 12:20:51 +0000
Message-ID: <573797.c6168197968@nixpkgs.nixlore.dev>
In-Reply-To: <573797@nixpkgs.nixlore.dev>
References: <573797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573797#issuecomment-6168197968
X-GitHub-Login: dstengele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not build for me in the sandbox. It hangs after pnpm calls `nest build`.
I bisected the upstream repo and arrived on this commit after which the build breaks: https://github.com/bookorbit/bookorbit/commit/05a55d6b62181b6b070eec2a181fcc092d04029a

It seems that NestJS 12 changed something there. Will investigate further.
