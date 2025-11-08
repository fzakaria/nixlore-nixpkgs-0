From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.xone: 0.4.8 -> 0.5.0
Date: Sat, 08 Nov 2025 00:53:44 +0000
Message-ID: <459620.patch.d904acdf014c@nixpkgs.nixlore.dev>
In-Reply-To: <459620@nixpkgs.nixlore.dev>
References: <459620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459620/commits/d904acdf014cd59812ffa5b3c65d8b9e15329048
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/xone/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/xone/default.nix b/pkgs/os-specific/linux/xone/default.nix
index c80ae4261577..a3facc635bcd 100644
--- a/pkgs/os-specific/linux/xone/default.nix
+++ b/pkgs/os-specific/linux/xone/default.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xone";
-  version = "0.4.8";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "dlundqvist";
     repo = "xone";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EXJBqzO4e2SJGrPvB0VYzIQf09uo5OfNdBQw5UqskYg=";
+    hash = "sha256-Ca7JsyFGsi6iiNusbEgIGc3jHeNLBwKKYzqcm3O6GxU=";
   };
 
   setSourceRoot = ''
@@ -43,6 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
       fazzi
     ];
     platforms = lib.platforms.linux;
-    broken = kernel.kernelOlder "6";
+    broken = kernel.kernelOlder "6.5";
   };
 })
