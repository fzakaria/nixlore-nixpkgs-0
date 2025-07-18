From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clarify our stance on `nixpkgs-review`
Date: Fri, 18 Jul 2025 18:12:04 +0000
Message-ID: <426408.c3090276979@nixpkgs.nixlore.dev>
In-Reply-To: <426408@nixpkgs.nixlore.dev>
References: <426408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426408#issuecomment-3090276979
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is the case for `nixpkgs-review pr`, but the docs say to use `nixpkgs-review rev HEAD` which requires a local evaluation. Amending the docs to reccomend publishing PRs as a draft first, then running nixpkgs-review against it to leverage the GHA evaluations may be a good idea. 👍

Ah! OK, I see that now. Actually, with #425831, we don't specifically suggest `rev HEAD` anymore, so that's a step in the right direction. But I see that we could make this more explicit.
