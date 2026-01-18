From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ci/supportedBranches: export split()
Date: Sun, 18 Jan 2026 02:28:48 +0000
Message-ID: <481205.patch.82d83c564c2d@nixpkgs.nixlore.dev>
In-Reply-To: <481205@nixpkgs.nixlore.dev>
References: <481205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481205/commits/82d83c564c2d493d1a498c497eaa12bcdc24027d
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
