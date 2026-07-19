From: "Leonard Sheng Sheng Lee" <leonard.sheng.sheng.lee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timelimit: adopt
Date: Sun, 19 Jul 2026 19:31:17 +0000
Message-ID: <543598.patch.4d590af40e5c@nixpkgs.nixlore.dev>
In-Reply-To: <543598@nixpkgs.nixlore.dev>
References: <543598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543598/commits/4d590af40e5c8c114df13231801d25852ba5b215
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/458096.

Signed-off-by: Leonard Sheng Sheng Lee <leonard.sheng.sheng.lee@gmail.com>
(cherry picked from commit 3435825c66ec487a9a2f727dce41627766dea07a)
---
 pkgs/by-name/ti/timelimit/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/timelimit/package.nix b/pkgs/by-name/ti/timelimit/package.nix
index b80ff791acc0..f68acb32c985 100644
--- a/pkgs/by-name/ti/timelimit/package.nix
+++ b/pkgs/by-name/ti/timelimit/package.nix
@@ -31,7 +31,9 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://devel.ringlet.net/sysutils/timelimit/";
     license = lib.licenses.bsd2;
     platforms = lib.platforms.all;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      sheeeng
+    ];
     mainProgram = "timelimit";
   };
 })
