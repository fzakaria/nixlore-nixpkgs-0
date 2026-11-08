From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi-unwrapped: 2.0.0 -> 2.1.0
Date: Sun, 08 Nov 2026 05:11:54 +0000
Message-ID: <584833.patch.8cf295af89c3@nixpkgs.nixlore.dev>
In-Reply-To: <584833@nixpkgs.nixlore.dev>
References: <584833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584833/commits/8cf295af89c3ec34095e37034596794d5c3ba07c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rofi-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/rofi-unwrapped/package.nix b/pkgs/by-name/ro/rofi-unwrapped/package.nix
index 2f7b2405609d..2a79e60bb1be 100644
--- a/pkgs/by-name/ro/rofi-unwrapped/package.nix
+++ b/pkgs/by-name/ro/rofi-unwrapped/package.nix
@@ -35,14 +35,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rofi-unwrapped";
-  version = "2.0.0";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "davatorium";
     repo = "rofi";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-akKwIYH9OoCh4ZE/bxKPCppxXsUhplvfRjSGsdthFk4=";
+    hash = "sha256-4SyFKqv5rm+R2fbzc9dUeE7CEIr/ZGGRrXqJhiYCJHs=";
   };
 
   preConfigure = ''
