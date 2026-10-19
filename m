From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.mcp: 1.29.0 -> 2.2.0
Date: Mon, 19 Oct 2026 09:01:28 +0000
Message-ID: <575004.c6263570853@nixpkgs.nixlore.dev>
In-Reply-To: <575004@nixpkgs.nixlore.dev>
References: <575004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575004#issuecomment-6263570853
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > this would remove version 1?
> 
> Feel free to add `python3Packages.mcp_1` but don't put it in `dependencies`. Use `overrideScope` instead.

My point is that this PR might break packages that are not compatible with mcp2
We need to ensure that somehow
