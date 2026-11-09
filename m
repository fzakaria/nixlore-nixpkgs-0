From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.anthropic: 1.8.0 -> 2.3.0
Date: Mon, 09 Nov 2026 19:06:14 +0000
Message-ID: <575786.c6748843824@nixpkgs.nixlore.dev>
In-Reply-To: <575786@nixpkgs.nixlore.dev>
References: <575786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575786#issuecomment-6748843824
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > We should disable the anthropic-related tests: https://github.com/PrefectHQ/fastmcp/blob/v3.4.7/fastmcp_slim/pyproject.toml#L67
> > 
> > 
> > @sarahec Can you add a commit that does this?

Here's the problem: `fastmcp` and `fastmcp-slim` depend on `mcp-types` which is part of the `fastmcp` monorepo. They all share the same version number.

Perhaps we could land #563493 first?
