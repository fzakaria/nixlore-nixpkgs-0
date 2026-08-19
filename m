From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ticcutils: 0.37 -> 0.38
Date: Wed, 19 Aug 2026 15:59:18 +0000
Message-ID: <554349.patch.81d2c15af973@nixpkgs.nixlore.dev>
In-Reply-To: <554349@nixpkgs.nixlore.dev>
References: <554349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554349/commits/81d2c15af973ffa1364445627f91a70175089962
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/ticcutils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/ticcutils/package.nix b/pkgs/by-name/ti/ticcutils/package.nix
index 501bf2626d1e..a3f036d92743 100644
--- a/pkgs/by-name/ti/ticcutils/package.nix
+++ b/pkgs/by-name/ti/ticcutils/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ticcutils";
-  version = "0.37";
+  version = "0.38";
 
   src = fetchFromGitHub {
     owner = "LanguageMachines";
     repo = "ticcutils";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jpwiRVpzALBUf4DxpRblEPLgXXOh2luHnTQg8nuQAwo=";
+    hash = "sha256-VdTeM3nGRAPJDEqmltaw2NmgNIm2uar/QL/K6bJ/5Bo=";
   };
 
   nativeBuildInputs = [
