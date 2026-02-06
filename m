From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.11] Kernel updates for 2026-02-06
Date: Fri, 06 Feb 2026 23:54:43 +0000
Message-ID: <487700.c3863069540@nixpkgs.nixlore.dev>
In-Reply-To: <487700@nixpkgs.nixlore.dev>
References: <487700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487700#issuecomment-3863069540
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doh! I correctly detected this as a kernel update (https://github.com/NixOS/nixpkgs/actions/runs/21759622847/job/62779816308?pr=487700#step:11:24), even. But I didn't check for it in [one if condition](https://github.com/nixos/nixpkgs/blob/master/ci/github-script/check-target-branch.js#L125).

I'll bypass the queue (as this particular check does not break the base branch if merged.). Thanks for reporting/checking.
