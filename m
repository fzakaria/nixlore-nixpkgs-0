From: "isolatedwebappdev" <231138628+isolatedwebappdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-export: 3.9.0 -> 3.9.1
Date: Wed, 19 Aug 2026 00:10:18 +0000
Message-ID: <554123.patch.20195f49e3ff@nixpkgs.nixlore.dev>
In-Reply-To: <554123@nixpkgs.nixlore.dev>
References: <554123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554123/commits/20195f49e3ffaa8d9fa72a3f0a197f857451a65e
X-GitHub-Login: isolatedwebappdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signal-export/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/signal-export/package.nix b/pkgs/by-name/si/signal-export/package.nix
index 7d212d3d71d9..50a6959d959d 100644
--- a/pkgs/by-name/si/signal-export/package.nix
+++ b/pkgs/by-name/si/signal-export/package.nix
@@ -7,13 +7,13 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "signal-export";
-  version = "3.9.0";
+  version = "3.9.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "signal_export";
-    hash = "sha256-iJfbeY1xVWsg95TpZqauTyy9uywWp6jZAdMlZaPDDmQ=";
+    hash = "sha256-wzaVP1wnInpH6N07EFxspoR1kVowChniUHKDH75ZnLc=";
   };
 
   build-system = with python3.pkgs; [
