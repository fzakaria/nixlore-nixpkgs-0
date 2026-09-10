From: "remix7531" <remix7531@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mcp: 1.29.0 -> 2.1.1
Date: Thu, 10 Sep 2026 19:45:50 +0000
Message-ID: <556839.c5624486471@nixpkgs.nixlore.dev>
In-Reply-To: <556839@nixpkgs.nixlore.dev>
References: <556839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556839#issuecomment-5624486471
X-GitHub-Login: remix7531
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this breaks that lean-lsp-mcp, since 0.28.1 imports mcp.server.fastmcp at module level and 2.x turns it into a stub that raises. The fix is lean-lsp-mcp 0.30.0, which also needs leanclient>=0.13.2 (#561984) and certifi>=2026.7.22 (#554025), so I'll bump it once those land.
