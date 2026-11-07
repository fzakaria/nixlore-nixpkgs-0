From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.doclang: 0.8.1 -> 0.12.0
Date: Sat, 07 Nov 2026 13:14:14 +0000
Message-ID: <584476.patch.7879f47f044e@nixpkgs.nixlore.dev>
In-Reply-To: <584476@nixpkgs.nixlore.dev>
References: <584476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584476/commits/7879f47f044e67cb478e34190d98c14d9cc10889
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/doclang/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/doclang/default.nix b/pkgs/development/python-modules/doclang/default.nix
index 7d19feed6ccf..befdd438a4cb 100644
--- a/pkgs/development/python-modules/doclang/default.nix
+++ b/pkgs/development/python-modules/doclang/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "doclang";
-  version = "0.8.1";
+  version = "0.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "doclang-project";
     repo = "doclang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c/T1igyUVPoK5WC5NjQEHP8fLsNO473bgaAcUjrRiFw=";
+    hash = "sha256-qYNcx/R4t33AL5gPD+fC1p8aNAuOH+T3W2kG/wi32+g=";
   };
 
   build-system = [
