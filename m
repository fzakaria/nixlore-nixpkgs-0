From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mhcgnomes: 3.67.0 -> 3.70.3
Date: Mon, 16 Nov 2026 14:04:37 +0000
Message-ID: <589037.patch.786630d74554@nixpkgs.nixlore.dev>
In-Reply-To: <589037@nixpkgs.nixlore.dev>
References: <589037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589037/commits/786630d74554fc5185750501d237b9ed890c9419
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mhcgnomes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mhcgnomes/default.nix b/pkgs/development/python-modules/mhcgnomes/default.nix
index e6929eae7308..526ab0b4cd88 100644
--- a/pkgs/development/python-modules/mhcgnomes/default.nix
+++ b/pkgs/development/python-modules/mhcgnomes/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mhcgnomes";
-  version = "3.67.0";
+  version = "3.70.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pirl-unc";
     repo = "mhcgnomes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6eRXNFiu/ohiZPquoLvxD6eHR6cck9WuZJTBbzKYLvs=";
+    hash = "sha256-fVa5U8qf0SprLhS8YacYZ05kkOk1KCaVRY0dlB3h9S0=";
   };
 
   build-system = [
