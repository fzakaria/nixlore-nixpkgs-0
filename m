From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/manual-file-edits: convert to TypeScript
Date: Sat, 19 Sep 2026 00:42:24 +0000
Message-ID: <559963.r5253809133@nixpkgs.nixlore.dev>
In-Reply-To: <559963@nixpkgs.nixlore.dev>
References: <559963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559963#pullrequestreview-5253809133
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks fairly trivial. I assume because we haven't migrated to checking out CI files from `GITHUB_WORKFLOW_SHA`, we'll run into the same base-branch-out-of-sync-with-workflow issues after merge (for stable branches, staging, etc).

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
