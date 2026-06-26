From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coinbase-advanced-py: 1.8.3 -> 1.8.4
Date: Fri, 26 Jun 2026 05:33:55 +0000
Message-ID: <535487.patch.0acb4d2c47b1@nixpkgs.nixlore.dev>
In-Reply-To: <535487@nixpkgs.nixlore.dev>
References: <535487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535487/commits/0acb4d2c47b10060a964bc447d0d311c0c890e4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/coinbase-advanced-py/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coinbase-advanced-py/default.nix b/pkgs/development/python-modules/coinbase-advanced-py/default.nix
index e8f6450de417..71086b384285 100644
--- a/pkgs/development/python-modules/coinbase-advanced-py/default.nix
+++ b/pkgs/development/python-modules/coinbase-advanced-py/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "coinbase-advanced-py";
-  version = "1.8.3";
+  version = "1.8.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "coinbase";
     repo = "coinbase-advanced-py";
     tag = "v${version}";
-    hash = "sha256-iGSe0OSCrmglaVzzJOIWwoz9DXLIE82EqK9R2QiTEUw=";
+    hash = "sha256-kr2S6oB5H/SpmZgcK+dAJyMijp5OdxLszTbc6yAcX6I=";
   };
 
   build-system = [
