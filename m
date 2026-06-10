From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lixPackageSets.stable: 2.94 -> 2.95
Date: Wed, 10 Jun 2026 05:50:43 +0000
Message-ID: <530224.patch.b7e2e556e1b3@nixpkgs.nixlore.dev>
In-Reply-To: <530224@nixpkgs.nixlore.dev>
References: <530224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530224/commits/b7e2e556e1b39a9b71d4f5cbee3281d6a2bf55b7
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not aware of any major regressions/bugs that still exist in 2.95,
but there are some that remain in 2.94 - such as
https://git.lix.systems/lix-project/lix/issues/1217
---
 pkgs/tools/package-management/lix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index b5ae38f161d3..392320cb4d02 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -253,7 +253,7 @@ lib.makeExtensible (
 
     latest = self.lix_2_95;
 
-    stable = self.lix_2_94;
+    stable = self.lix_2_95;
 
     # Previously, `nix-eval-jobs` was not packaged here, so we export an
     # attribute with the previously-expected structure for compatibility. This
