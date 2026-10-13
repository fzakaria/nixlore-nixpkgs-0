From: "ABHILASH M" <214151262+MrAbhi19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magic-vlsi: add maintainer
Date: Tue, 13 Oct 2026 19:38:51 +0000
Message-ID: <573735.patch.dd772d49753f@nixpkgs.nixlore.dev>
In-Reply-To: <573735@nixpkgs.nixlore.dev>
References: <573735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573735/commits/dd772d49753fdb66933d5823271e404d90920956
X-GitHub-Login: MrAbhi19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/magic-vlsi/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/magic-vlsi/package.nix b/pkgs/by-name/ma/magic-vlsi/package.nix
index 4876dbf8dd7e..59990c93126e 100644
--- a/pkgs/by-name/ma/magic-vlsi/package.nix
+++ b/pkgs/by-name/ma/magic-vlsi/package.nix
@@ -99,6 +99,9 @@ stdenv.mkDerivation (finalAttrs: {
     description = "VLSI layout tool written in Tcl";
     homepage = "http://opencircuitdesign.com/magic/";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ thoughtpolice ];
+    maintainers = with lib.maintainers; [
+      thoughtpolice
+      MrAbhi19
+    ];
   };
 })
