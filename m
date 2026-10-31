From: "poyo86" <232233992+poyo86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sc-controller: 0.7.2 -> 0.7.6
Date: Sat, 31 Oct 2026 15:39:38 +0000
Message-ID: <581441.patch.81d8750bfb83@nixpkgs.nixlore.dev>
In-Reply-To: <581441@nixpkgs.nixlore.dev>
References: <581441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581441/commits/81d8750bfb834deb78d2cf35daf2edff079bdb58
X-GitHub-Login: poyo86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sc-controller/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/sc-controller/package.nix b/pkgs/by-name/sc/sc-controller/package.nix
index 48bc383b9bab..bbdc47f65bf7 100644
--- a/pkgs/by-name/sc/sc-controller/package.nix
+++ b/pkgs/by-name/sc/sc-controller/package.nix
@@ -21,14 +21,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "sc-controller";
-  version = "0.7.2";
+  version = "0.7.6";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "C0rn3j";
     repo = "sc-controller";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Sp7sds+FoAOaSCwJuTxCijO5ZIU4JXhL47MGbAf/k1s=";
+    hash = "sha256-zxQiVLqpiKogrq1fEWwn3gJ2S9x7k2C7YE2kT+41X2o=";
   };
 
   nativeBuildInputs = [
