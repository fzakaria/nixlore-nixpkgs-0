From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Fri, 31 Oct 2025 14:34:19 +0000
Message-ID: <451168.c3473364553@nixpkgs.nixlore.dev>
In-Reply-To: <451168@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#issuecomment-3473364553
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * First of all, the (new) merge-bot should check whether the maintainer is actually part of the nixpkgs-maintainers team, before merging.
> [...]
> * Furthermore, we should always take the maintainer information from the target branch _at the time of posting the comment_, not from when Eval on the PR ran.

Both of these are now implemented. Feature-wise this is ready, I think.
