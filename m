From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mplcursors: 0.7 -> 0.7.1
Date: Thu, 26 Mar 2026 09:57:58 +0000
Message-ID: <503694.patch.f828b1a7c98e@nixpkgs.nixlore.dev>
In-Reply-To: <503694@nixpkgs.nixlore.dev>
References: <503694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503694/commits/f828b1a7c98e83348a7a48bce74144cda119b405
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mplcursors/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mplcursors/default.nix b/pkgs/development/python-modules/mplcursors/default.nix
index 1fc443d9f9fc..8dd17cf92f34 100644
--- a/pkgs/development/python-modules/mplcursors/default.nix
+++ b/pkgs/development/python-modules/mplcursors/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "mplcursors";
-  version = "0.7";
+  version = "0.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anntzer";
     repo = "mplcursors";
     rev = "v${version}";
-    hash = "sha256-bHBMi9xtawV50xPyR1vsGg+1KmTWjeErP9yh2tZxTIg=";
+    hash = "sha256-ZHX//AUVSF91cHxyiL4klglJ2Ef3iSE6oOancL+gQbA=";
   };
 
   build-system = [
