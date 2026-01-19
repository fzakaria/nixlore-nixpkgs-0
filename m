From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ci/supportedBranches: export split()
Date: Mon, 19 Jan 2026 19:21:49 +0000
Message-ID: <481734.patch.aff85ab82b5f@nixpkgs.nixlore.dev>
In-Reply-To: <481734@nixpkgs.nixlore.dev>
References: <481734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481734/commits/aff85ab82b5fd766d21e086843594ef450312ce7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 82d83c564c2d493d1a498c497eaa12bcdc24027d)
---
 ci/supportedBranches.js | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/supportedBranches.js b/ci/supportedBranches.js
index 003b437613f7..2f4bf5abfb40 100755
--- a/ci/supportedBranches.js
+++ b/ci/supportedBranches.js
@@ -44,7 +44,7 @@ function classify(branch) {
   }
 }
 
-module.exports = { classify }
+module.exports = { classify, split }
 
 // If called directly via CLI, runs the following tests:
 if (!module.parent) {
