From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.arxiv: 4.0.2 -> 4.1.0
Date: Thu, 19 Nov 2026 05:41:11 +0000
Message-ID: <590233.patch.9a67184ec729@nixpkgs.nixlore.dev>
In-Reply-To: <590233@nixpkgs.nixlore.dev>
References: <590233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590233/commits/9a67184ec729374885b79b949c72d48be588fe05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/arxiv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/arxiv/default.nix b/pkgs/development/python-modules/arxiv/default.nix
index 3680da2b1591..87624637817c 100644
--- a/pkgs/development/python-modules/arxiv/default.nix
+++ b/pkgs/development/python-modules/arxiv/default.nix
@@ -17,14 +17,14 @@
 }:
 buildPythonPackage rec {
   pname = "arxiv";
-  version = "4.0.2";
+  version = "4.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lukasschwab";
     repo = "arxiv.py";
     tag = version;
-    hash = "sha256-j3pqn7mb7Luq+V6wHmMuxxFflM08a7kmqdDT2E7NggU=";
+    hash = "sha256-hmGE2unTZoo5R9bTWX6iUwiKphD0a6T6uZLu+Fu/e8Q=";
   };
 
   build-system = [
