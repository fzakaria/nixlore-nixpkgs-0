From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] indilib: 2.2.4.2 -> 2.2.5
Date: Thu, 23 Apr 2026 15:03:07 +0000
Message-ID: <512809.patch.4bbafd9cf30f@nixpkgs.nixlore.dev>
In-Reply-To: <512809@nixpkgs.nixlore.dev>
References: <512809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512809/commits/4bbafd9cf30fe215d102746c1126e0d47ee4aa3c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/astronomy/indilib/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/astronomy/indilib/default.nix b/pkgs/development/libraries/science/astronomy/indilib/default.nix
index 40584308c4c4..657a37eccfeb 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/default.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/default.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "indilib";
-  version = "2.2.4.2";
+  version = "2.2.5";
 
   src = fetchFromGitHub {
     owner = "indilib";
     repo = "indi";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-DISO8UHrH0cjXe+xTAOdFRce61tOk0SS/CAdsen9cXA=";
+    hash = "sha256-3MA1+KfsxO5aV06/dRrPF/5u0p58vq6czX3Brtvd/AU=";
   };
 
   nativeBuildInputs = [
