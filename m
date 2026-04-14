From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.realtime: 2.28.3 -> 3.0.0a1
Date: Tue, 14 Apr 2026 07:02:57 +0000
Message-ID: <509837.patch.623ed7a8d3d7@nixpkgs.nixlore.dev>
In-Reply-To: <509837@nixpkgs.nixlore.dev>
References: <509837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509837/commits/623ed7a8d3d7075092ca0a070b255332be299acc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/realtime/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/realtime/default.nix b/pkgs/development/python-modules/realtime/default.nix
index 9b4a95b66703..f3865a449528 100644
--- a/pkgs/development/python-modules/realtime/default.nix
+++ b/pkgs/development/python-modules/realtime/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "realtime";
-  version = "2.28.3";
+  version = "3.0.0a1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "supabase";
     repo = "supabase-py";
     tag = "v${version}";
-    hash = "sha256-Ra7Ig9IMWouMIadx6mg/pe8GlgLCavR6OsPjqgySTCw=";
+    hash = "sha256-Pvu2zyRKS99/KEIWwQXBR7Moegt0KITiaMWi5mi+CL4=";
   };
 
   sourceRoot = "${src.name}/src/realtime";
