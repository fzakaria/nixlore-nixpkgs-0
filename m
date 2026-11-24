From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scrap-engine: 1.5.4 -> 1.6.0
Date: Tue, 24 Nov 2026 23:16:07 +0000
Message-ID: <592732.patch.6dbc09f26908@nixpkgs.nixlore.dev>
In-Reply-To: <592732@nixpkgs.nixlore.dev>
References: <592732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592732/commits/6dbc09f26908dd7585f18c9601dec9e0cfefe1a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scrap-engine/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scrap-engine/default.nix b/pkgs/development/python-modules/scrap-engine/default.nix
index 360ad5defc46..776fcd45ab20 100644
--- a/pkgs/development/python-modules/scrap-engine/default.nix
+++ b/pkgs/development/python-modules/scrap-engine/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "scrap-engine";
-  version = "1.5.4";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "scrap_engine";
     inherit version;
-    hash = "sha256-vw3nCxU6KTGR1qCB2TZTT4Y40q2++orp2tKsJkSWpAA=";
+    hash = "sha256-z7g5yFvwqiTfmaV8PVTxAFPxiiyL3u//6VZzsUFMCc0=";
   };
 
   build-system = [
