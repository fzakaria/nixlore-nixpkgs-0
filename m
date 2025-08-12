From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: fix compare job not running
Date: Tue, 12 Aug 2025 09:06:02 +0000
Message-ID: <433043.c3178422020@nixpkgs.nixlore.dev>
In-Reply-To: <433043@nixpkgs.nixlore.dev>
References: <433043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433043#issuecomment-3178422020
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed this fixes regular PRs. We can also see that `PR / Eval / compare (pull_request_target)` is skipped (the bug), while the same for `pull_request` runs fine now.

I didn't test the case with `versions` running, will do so later. For now, this fixes all regular PRs.
