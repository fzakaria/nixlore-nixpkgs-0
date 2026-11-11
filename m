From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qlcplus: 5.3.0 -> 5.3.1
Date: Wed, 11 Nov 2026 17:57:22 +0000
Message-ID: <586829.patch.41e156076254@nixpkgs.nixlore.dev>
In-Reply-To: <586829@nixpkgs.nixlore.dev>
References: <586829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586829/commits/41e15607625477ad30d2b312be1986c009befeb4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ql/qlcplus/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ql/qlcplus/package.nix b/pkgs/by-name/ql/qlcplus/package.nix
index d07c2895202c..19821d94b5c7 100644
--- a/pkgs/by-name/ql/qlcplus/package.nix
+++ b/pkgs/by-name/ql/qlcplus/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation rec {
   pname = "qlcplus";
-  version = "5.3.0";
+  version = "5.3.1";
 
   src = fetchFromGitHub {
     owner = "mcallegari";
     repo = "qlcplus";
     rev = "QLC+_${version}";
-    hash = "sha256-55Jy4t60Lc6YOGko6fW/pUjS5uAiNhVDn4bm8LBWkzI=";
+    hash = "sha256-NRJDQ+j6kc+WirBUUsal90YDPYnp9Q5HuqtSL5bWWco=";
   };
 
   nativeBuildInputs = [
@@ -101,7 +101,7 @@ stdenv.mkDerivation rec {
   versionCheckKeepEnvironment = [ "QT_QPA_PLATFORM" ];
 
   passthru.updateScript = nix-update-script {
-    # Tags look like QLC+_5.3.0
+    # Tags look like QLC+_5.3.1
     extraArgs = [ "--version-regex=^QLC\\+_(.*)$" ];
   };
 
