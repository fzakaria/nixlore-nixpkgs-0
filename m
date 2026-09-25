From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] tclPackages.tclvfs: fix homepage
Date: Fri, 25 Sep 2026 22:34:06 +0000
Message-ID: <566989.patch.21e149064196@nixpkgs.nixlore.dev>
In-Reply-To: <566989@nixpkgs.nixlore.dev>
References: <566989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566989/commits/21e1490641968a8176ba3716577bddf97e984aeb
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/by-name/tc/tclvfs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tcl-modules/by-name/tc/tclvfs/package.nix b/pkgs/development/tcl-modules/by-name/tc/tclvfs/package.nix
index 0fde102cc2a7..cad767f9e3a9 100644
--- a/pkgs/development/tcl-modules/by-name/tc/tclvfs/package.nix
+++ b/pkgs/development/tcl-modules/by-name/tc/tclvfs/package.nix
@@ -15,7 +15,7 @@ mkTclDerivation {
 
   meta = {
     description = "Tcl extension that exposes Tcl's Virtual File System (VFS) subsystem to the script level";
-    homepage = "https://core.tcl.tk/tclvfs";
+    homepage = "https://www.tcl-lang.org/";
     license = lib.licenses.tcltk;
     longDescription = ''
       The TclVfs project aims to provide an extension to the Tcl language which
