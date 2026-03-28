From: "MCB-SMART-BOY" <2720838051@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] maintainers: add mcbsmartboy
Date: Sat, 28 Mar 2026 00:28:34 +0000
Message-ID: <504260.patch.b491ae23d8bf@nixpkgs.nixlore.dev>
In-Reply-To: <504260@nixpkgs.nixlore.dev>
References: <504260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504260/commits/b491ae23d8bfe80e49ca1450067e58100b2903ab
X-GitHub-Login: MCB-SMART-BOY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    | 6 ++++++
 pkgs/by-name/gr/gridix/package.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c34e90d5dc0f..30ca77912fe5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17077,6 +17077,12 @@
     githubId = 2971615;
     name = "Marius Bergmann";
   };
+  mcbsmartboy = {
+    email = "mcb2720838051@gmail.com";
+    github = "MCB-SMART-BOY";
+    githubId = 177301053;
+    name = "mcb";
+  };
   mccartykim = {
     email = "mccartykim@zoho.com";
     github = "mccartykim";
diff --git a/pkgs/by-name/gr/gridix/package.nix b/pkgs/by-name/gr/gridix/package.nix
index 17965181596f..503e5eb5449d 100644
--- a/pkgs/by-name/gr/gridix/package.nix
+++ b/pkgs/by-name/gr/gridix/package.nix
@@ -44,7 +44,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/MCB-SMART-BOY/Gridix";
     changelog = "https://github.com/MCB-SMART-BOY/Gridix/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ mcb-smart-boy ];
+    maintainers = with lib.maintainers; [ mcbsmartboy ];
     mainProgram = "gridix";
     platforms = lib.platforms.linux;
   };
