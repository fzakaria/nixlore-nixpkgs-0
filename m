From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkosi: 25.3-unstable-2025-04-01 -> 25.3
Date: Mon, 01 Sep 2025 12:28:04 +0000
Message-ID: <439164.patch.2f616d5f176f@nixpkgs.nixlore.dev>
In-Reply-To: <439164@nixpkgs.nixlore.dev>
References: <439164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439164/commits/2f616d5f176f09eac009e86529bba5442590e9d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/mkosi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/virtualization/mkosi/default.nix b/pkgs/tools/virtualization/mkosi/default.nix
index 42705165bf61..10108277497e 100644
--- a/pkgs/tools/virtualization/mkosi/default.nix
+++ b/pkgs/tools/virtualization/mkosi/default.nix
@@ -58,7 +58,7 @@ let
 in
 python3Packages.buildPythonApplication rec {
   pname = "mkosi";
-  version = "25.3-unstable-2025-04-01";
+  version = "25.3";
   format = "pyproject";
 
   outputs = [
