From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lanraragi: 0.9.81 -> 0.9.82
Date: Sat, 07 Nov 2026 12:36:36 +0000
Message-ID: <584462.patch.d70c679d8b77@nixpkgs.nixlore.dev>
In-Reply-To: <584462@nixpkgs.nixlore.dev>
References: <584462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584462/commits/d70c679d8b7768dd4f9fd787ff5cf3bfa80511a0
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lanraragi/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/lanraragi/package.nix b/pkgs/by-name/la/lanraragi/package.nix
index 7aaae0ac3441..13d60d198905 100644
--- a/pkgs/by-name/la/lanraragi/package.nix
+++ b/pkgs/by-name/la/lanraragi/package.nix
@@ -13,13 +13,13 @@
 
 buildNpmPackage rec {
   pname = "lanraragi";
-  version = "0.9.81";
+  version = "0.9.82";
 
   src = fetchFromGitHub {
     owner = "Difegue";
     repo = "LANraragi";
     tag = "v.${version}";
-    hash = "sha256-oXId9VrNNp/S1ZrNFba/9jMqE3/qZWB63dU3DpLiDDo=";
+    hash = "sha256-Uk1qGpH+CDfBAdI/6IMsAdFFt9OM9EoFeyz7Hej5ERM=";
   };
 
   patches = [
@@ -83,7 +83,6 @@ buildNpmPackage rec {
       ParallelLoops
       MCE # (has MCE::Loop)
       MCEShared
-      SysCpuAffinity
       FileChangeNotify
       ModulePluggable
       TimeLocal
