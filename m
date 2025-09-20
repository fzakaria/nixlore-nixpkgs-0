From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix(podman): add mandatory runtime dependencies
Date: Sat, 20 Sep 2025 17:14:41 +0000
Message-ID: <444116.c3315113538@nixpkgs.nixlore.dev>
In-Reply-To: <444116@nixpkgs.nixlore.dev>
References: <444116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444116#issuecomment-3315113538
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> thanks for approving, but it seems that you need to approve a workflow for this to be able to auto merge.

That's not quite right. The workflows that need manual approving are only the ones that ["test"](https://github.com/NixOS/nixpkgs/blob/52c032768a8bd0c7a23fdad4232e50a2962079c2/.github/workflows/test.yml) the workflows themselves; this is only relevant for PRs that modify the actual content of the workflows.

As for "auto merge", that's something that can be enabled by a committer _before_ CI has finished. When enabled, the PR gets merged when the `no PR failures` status check is successful.

Also, you can tell that `@saschagrunert` isn't a committer because their approval tick is grey instead of green. We welcome these kind of non-committer reviews, but we still need a committer to come along and do the actual merge (unless the PR is [eligible](https://github.com/NixOS/nixpkgs-merge-bot#constraints) for merging via the merge bot).
