From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coinbase-advanced-py: 1.8.2 -> 1.8.3
Date: Sat, 30 May 2026 04:57:30 +0000
Message-ID: <525840.patch.1a3c3c6c211a@nixpkgs.nixlore.dev>
In-Reply-To: <525840@nixpkgs.nixlore.dev>
References: <525840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525840/commits/1a3c3c6c211a7ddcffb3c4bb85bdd6242f08524d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/coinbase-advanced-py/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coinbase-advanced-py/default.nix b/pkgs/development/python-modules/coinbase-advanced-py/default.nix
index 3d46ac84cff9..e8f6450de417 100644
--- a/pkgs/development/python-modules/coinbase-advanced-py/default.nix
+++ b/pkgs/development/python-modules/coinbase-advanced-py/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "coinbase-advanced-py";
-  version = "1.8.2";
+  version = "1.8.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "coinbase";
     repo = "coinbase-advanced-py";
     tag = "v${version}";
-    hash = "sha256-1XJ4QnFJVSbSCfkB16+UTARXqhlsy36Db3S6ju6nJUY=";
+    hash = "sha256-iGSe0OSCrmglaVzzJOIWwoz9DXLIE82EqK9R2QiTEUw=";
   };
 
   build-system = [
