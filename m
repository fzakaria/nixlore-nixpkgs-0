From: "ABHILASH M" <214151262+MrAbhi19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Formated maintainer list
Date: Tue, 13 Oct 2026 19:22:38 +0000
Message-ID: <573729.patch.328c2b8b6d1b@nixpkgs.nixlore.dev>
In-Reply-To: <573729@nixpkgs.nixlore.dev>
References: <573729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573729/commits/328c2b8b6d1b7334cb5378d723e839b7ec4e81ea
X-GitHub-Login: MrAbhi19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/magic-vlsi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/magic-vlsi/package.nix b/pkgs/by-name/ma/magic-vlsi/package.nix
index a99c6a2798c4..59990c93126e 100644
--- a/pkgs/by-name/ma/magic-vlsi/package.nix
+++ b/pkgs/by-name/ma/magic-vlsi/package.nix
@@ -99,8 +99,8 @@ stdenv.mkDerivation (finalAttrs: {
     description = "VLSI layout tool written in Tcl";
     homepage = "http://opencircuitdesign.com/magic/";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ 
-      thoughtpolice 
+    maintainers = with lib.maintainers; [
+      thoughtpolice
       MrAbhi19
     ];
   };
