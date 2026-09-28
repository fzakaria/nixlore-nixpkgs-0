From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/33] super: make use of `lib.licenses.mkLicense`
Date: Mon, 28 Sep 2026 21:05:18 +0000
Message-ID: <568021.patch.e1b1f2f952a3@nixpkgs.nixlore.dev>
In-Reply-To: <568021@nixpkgs.nixlore.dev>
References: <568021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568021/commits/e1b1f2f952a35bd5488854d23c84a197bb296570
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/super/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/super/package.nix b/pkgs/by-name/su/super/package.nix
index a2b911e44652..3c312caeba31 100644
--- a/pkgs/by-name/su/super/package.nix
+++ b/pkgs/by-name/su/super/package.nix
@@ -39,7 +39,8 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/brimdata/super/releases/tag/v${finalAttrs.version}";
     description = "Analytics database that puts JSON and relational tables on equal footing";
     homepage = "https://superdb.org";
-    license = {
+    license = lib.licenses.mkLicense {
+      shortName = "superDB10";
       free = false;
       fullName = "SuperDB Source Available License version 1.0";
       redistributable = true;
