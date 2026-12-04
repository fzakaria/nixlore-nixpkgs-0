From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffoscope: 340 -> 341
Date: Fri, 04 Dec 2026 22:48:18 +0000
Message-ID: <597709.patch.022ef37964df@nixpkgs.nixlore.dev>
In-Reply-To: <597709@nixpkgs.nixlore.dev>
References: <597709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597709/commits/022ef37964df391581e836bbbf14f60d06d1ede5
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://diffoscope.org/news/diffoscope-341-released/
---
 pkgs/by-name/di/diffoscope/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index 3f505200eaef..f33e9207317e 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -112,12 +112,12 @@ in
 # Note: when upgrading this package, please run the list-missing-tools.sh script as described below!
 python.pkgs.buildPythonApplication rec {
   pname = "diffoscope";
-  version = "340";
+  version = "341";
   pyproject = true;
 
   src = fetchurl {
     url = "https://diffoscope.org/archive/diffoscope-${version}.tar.bz2";
-    hash = "sha256-4LP5n/SkYg0BxJzW3jonjv9t9lR7hy3UxbHg0dxki1U=";
+    hash = "sha256-wcta4UMCqE4IB7smgPYfg6S4Z3UiRqpCZ/i8F/zVQro=";
   };
 
   outputs = [
