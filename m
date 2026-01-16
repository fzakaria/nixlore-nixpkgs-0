From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.hist: 2.9.1 -> 2.9.2
Date: Fri, 16 Jan 2026 20:07:56 +0000
Message-ID: <480798.patch.1ebe233006ec@nixpkgs.nixlore.dev>
In-Reply-To: <480798@nixpkgs.nixlore.dev>
References: <480798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480798/commits/1ebe233006ecefb51c87e283d68e3458d74fac5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hist/default.nix b/pkgs/development/python-modules/hist/default.nix
index d96c5b0a7008..863d2b76fd35 100644
--- a/pkgs/development/python-modules/hist/default.nix
+++ b/pkgs/development/python-modules/hist/default.nix
@@ -13,12 +13,12 @@
 
 buildPythonPackage rec {
   pname = "hist";
-  version = "2.9.1";
+  version = "2.9.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-kjxztsTVEicXXMgnk3vKl5Fgv+gxygmZJmUPcPabW2s=";
+    hash = "sha256-Z7+A4Vuxq5n4nM9liO+jV9FoJtaRBDtyYWXHgzSpBns=";
   };
 
   buildInputs = [
