From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.odc-loader: 0.6.4 -> 0.6.5
Date: Wed, 14 Oct 2026 18:06:20 +0000
Message-ID: <574085.patch.325715959ff2@nixpkgs.nixlore.dev>
In-Reply-To: <574085@nixpkgs.nixlore.dev>
References: <574085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574085/commits/325715959ff2d21ab67d517aa81b2b9f6979176c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/odc-loader/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/odc-loader/default.nix b/pkgs/development/python-modules/odc-loader/default.nix
index 18b3779249ee..3a54ad1227d5 100644
--- a/pkgs/development/python-modules/odc-loader/default.nix
+++ b/pkgs/development/python-modules/odc-loader/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "odc-loader";
-  version = "0.6.4";
+  version = "0.6.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "opendatacube";
     repo = "odc-loader";
     tag = finalAttrs.version;
-    hash = "sha256-nJSC93+uPzsZY0ZHmrodPkCIk2FZnZ2ksfJIvr+x0As=";
+    hash = "sha256-WrJL/ghcJCzzg9BfsvDa48lh2Wanihw8UIy0ZgWrAJo=";
   };
 
   build-system = [
