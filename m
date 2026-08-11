From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ci/github-script/run: correct variable name
Date: Tue, 11 Aug 2026 00:45:12 +0000
Message-ID: <551319.patch.e34052828ca4@nixpkgs.nixlore.dev>
In-Reply-To: <551319@nixpkgs.nixlore.dev>
References: <551319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551319/commits/e34052828ca4068799e49963af6151336a9421d2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 578ac009585ba14c32c7f490d24ce462b5a7f615)
---
 ci/github-script/run | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/ci/github-script/run b/ci/github-script/run
index 1ac5075dab1b..522a4dbebbdd 100755
--- a/ci/github-script/run
+++ b/ci/github-script/run
@@ -112,8 +112,8 @@ program
   .argument('<repo>', 'Name of the GitHub repository to run on (Example: nixpkgs)')
   .argument('<pr>', 'Number of the Pull Request to run on')
   .action(async (owner, repo, pr, options) => {
-    const checkCommitMessages = (await import('./check-target-branch.js')).default
-    await run(checkCommitMessages, owner, repo, pr, options)
+    const checkTargetBranch = (await import('./check-target-branch.js')).default
+    await run(checkTargetBranch, owner, repo, pr, options)
   })
 
 program
