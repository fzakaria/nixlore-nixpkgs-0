From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "ci/github-script/get-pr-commit-details: output file list for merge commits"
Date: Fri, 07 Aug 2026 11:53:39 +0000
Message-ID: <550153.patch.8b8215c878ed@nixpkgs.nixlore.dev>
In-Reply-To: <550153@nixpkgs.nixlore.dev>
References: <550153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550153/commits/8b8215c878ed735807039d0452e123b56daaba08
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 03bf53cdb59fa574088c106cc359fc07802664b4)
---
 ci/github-script/get-pr-commit-details.js | 1 -
 1 file changed, 1 deletion(-)

diff --git a/ci/github-script/get-pr-commit-details.js b/ci/github-script/get-pr-commit-details.js
index 5841bb8177eb..b268e7cf6202 100644
--- a/ci/github-script/get-pr-commit-details.js
+++ b/ci/github-script/get-pr-commit-details.js
@@ -84,7 +84,6 @@ async function getCommitDetailsForPR({ core, pr, repoPath }) {
             'log',
             '--format=%s\t%aN\t%aE\t%cN\t%cE',
             '--name-only',
-            '-m',
             '-1',
             sha,
           ],
