From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wxmaxima: 26.09.0 -> 26.10.0
Date: Thu, 29 Oct 2026 00:59:22 +0000
Message-ID: <580328.patch.dcc53744dbe2@nixpkgs.nixlore.dev>
In-Reply-To: <580328@nixpkgs.nixlore.dev>
References: <580328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580328/commits/dcc53744dbe2ef394428130c26fcda8d775c7380
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wx/wxmaxima/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wx/wxmaxima/package.nix b/pkgs/by-name/wx/wxmaxima/package.nix
index 7778d258c6a1..7c52f931c994 100644
--- a/pkgs/by-name/wx/wxmaxima/package.nix
+++ b/pkgs/by-name/wx/wxmaxima/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wxmaxima";
-  version = "26.09.0";
+  version = "26.10.0";
 
   src = fetchFromGitHub {
     owner = "wxMaxima-developers";
     repo = "wxmaxima";
     rev = "Version-${finalAttrs.version}";
-    hash = "sha256-H73xRePsOAtkg1OTNTTNBySxV3a/IkuMH1MOHBW1YlQ=";
+    hash = "sha256-ZJhvzsA+5Sa2e+qc/U7ihvfAghJwynr4mAj3Zijrn/M=";
   };
 
   buildInputs = [
