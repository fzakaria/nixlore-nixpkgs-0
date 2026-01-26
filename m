From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] ci/github-script/check-target-branch: simplify rebuildsAllTests variable
Date: Mon, 26 Jan 2026 00:50:34 +0000
Message-ID: <483828.patch.50590d21d520@nixpkgs.nixlore.dev>
In-Reply-To: <483828@nixpkgs.nixlore.dev>
References: <483828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483828/commits/50590d21d52048982e60ecd7980030d76d6c57a9
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/github-script/check-target-branch.js | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/github-script/check-target-branch.js b/ci/github-script/check-target-branch.js
index f17953b7ce8c..8c28921b52ce 100644
--- a/ci/github-script/check-target-branch.js
+++ b/ci/github-script/check-target-branch.js
@@ -89,7 +89,7 @@ async function checkTargetBranch({ github, context, core, dry }) {
     ...Object.values(changed.rebuildCountByKernel),
   )
   const rebuildsAllTests =
-    changed.attrdiff.changed.includes('nixosTests.simple') ?? false
+    changed.attrdiff.changed.includes('nixosTests.simple')
   core.info(
     `checkTargetBranch: PR causes ${maxRebuildCount} rebuilds and ${rebuildsAllTests ? 'does' : 'does not'} rebuild all NixOS tests.`,
   )
