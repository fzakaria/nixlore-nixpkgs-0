From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/lint-commits: fix link to commit conventions
Date: Fri, 13 Mar 2026 22:37:41 +0000
Message-ID: <499696.patch.f46848098692@nixpkgs.nixlore.dev>
In-Reply-To: <499696@nixpkgs.nixlore.dev>
References: <499696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499696/commits/f46848098692bef8a26ec7170f0d0950b4d5be45
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7d1f3b5df9808a2e43f2989880aa63e4ad21e71a)
---
 ci/github-script/lint-commits.js | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/github-script/lint-commits.js b/ci/github-script/lint-commits.js
index 4ef8b6f6ab04..1aa18e9477b0 100644
--- a/ci/github-script/lint-commits.js
+++ b/ci/github-script/lint-commits.js
@@ -145,7 +145,7 @@ async function checkCommitMessages({ github, context, core, repoPath }) {
   if (failures.size !== 0) {
     core.error(
       'Please review the guidelines at ' +
-        'https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions, ' +
+        '<https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions>, ' +
         'as well as the applicable area-specific guidelines linked there.',
     )
     core.setFailed('Committers: merging is discouraged.')
