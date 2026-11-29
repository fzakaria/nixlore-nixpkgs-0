From: "ChrisX101010" <ChrisX101010@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mcp-server-*: 2.5.0 -> 2.6.0
Date: Sun, 29 Nov 2026 18:19:25 +0000
Message-ID: <595112.c7260390665@nixpkgs.nixlore.dev>
In-Reply-To: <595112@nixpkgs.nixlore.dev>
References: <595112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595112#issuecomment-7260390665
X-GitHub-Login: ChrisX101010
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There must be one commit for each program, not one commit for 6 of them.

Thanks for the review, and sorry I missed the one-commit-per-package requirement. I’ve split the update into six commits, added an `Assisted-by` trailer to each, and updated the PR checklist.

The [nixpkgs-review report](https://github.com/NixOS/nixpkgs/pull/595112#issuecomment-7260154003) confirms that all six packages built on `x86_64-linux`, `aarch64-linux`, and `aarch64-darwin`.
