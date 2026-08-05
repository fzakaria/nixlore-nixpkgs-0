From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipx: 1.16.5 -> 1.16.6
Date: Wed, 05 Aug 2026 08:59:24 +0000
Message-ID: <549462.patch.f9629b43dd43@nixpkgs.nixlore.dev>
In-Reply-To: <549462@nixpkgs.nixlore.dev>
References: <549462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549462/commits/f9629b43dd439f03c8d685f317a5d3b92ed6e6f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pipx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pipx/default.nix b/pkgs/development/python-modules/pipx/default.nix
index 5b745ba3cecf..bbc6e0545cda 100644
--- a/pkgs/development/python-modules/pipx/default.nix
+++ b/pkgs/development/python-modules/pipx/default.nix
@@ -37,7 +37,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pipx";
-  version = "1.16.5";
+  version = "1.16.6";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -45,7 +45,7 @@ buildPythonPackage (finalAttrs: {
     owner = "pypa";
     repo = "pipx";
     tag = finalAttrs.version;
-    hash = "sha256-oeZxtH3Wkx8VIcS+rAYKndbArSez3nO7N8r4sknd7cw=";
+    hash = "sha256-2su1kJHrSYGnTKCXvWCWRQUMlR0oEhno90D57UIOCJU=";
   };
 
   patches = [
