From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/test: run when updating pinned.json
Date: Sun, 29 Mar 2026 19:23:47 +0000
Message-ID: <504785.patch.6affbf0b888f@nixpkgs.nixlore.dev>
In-Reply-To: <504785@nixpkgs.nixlore.dev>
References: <504785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504785/commits/6affbf0b888f388632caa9fc31f79732d49bd64f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 69a0ec08211dbb6550acde044181cd16ce544399)
---
 .github/workflows/test.yml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
index 8c4c7e7c1921..bf40e819491d 100644
--- a/.github/workflows/test.yml
+++ b/.github/workflows/test.yml
@@ -62,6 +62,7 @@ jobs:
               '.github/workflows/merge-group.yml',
               '.github/workflows/test.yml',
               'ci/github-script/supportedSystems.js',
+              'ci/pinned.json',
               'ci/supportedBranches.js',
             ].includes(file))) core.setOutput('merge-group', true)
 
@@ -85,6 +86,7 @@ jobs:
               'ci/github-script/reviews.js',
               'ci/github-script/supportedSystems.js',
               'ci/github-script/withRateLimit.js',
+              'ci/pinned.json',
               'ci/supportedBranches.js',
             ].includes(file))) core.setOutput('pr', true)
 
