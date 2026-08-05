From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "ci/github-script/get-pr-commit-details: output file list for merge commits"
Date: Wed, 05 Aug 2026 21:36:38 +0000
Message-ID: <549680.patch.03bf53cdb59f@nixpkgs.nixlore.dev>
In-Reply-To: <549680@nixpkgs.nixlore.dev>
References: <549680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549680/commits/03bf53cdb59fa574088c106cc359fc07802664b4
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/github-script/get-pr-commit-details.js | 1 -
 1 file changed, 1 deletion(-)

diff --git a/ci/github-script/get-pr-commit-details.js b/ci/github-script/get-pr-commit-details.js
index 097e14db7047..00c1211de95d 100644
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
