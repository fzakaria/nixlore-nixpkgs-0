From: "Mars-Wave" <57585293+Mars-Wave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wdisplays: 1.1.3 -> 1.3.0
Date: Sun, 04 Oct 2026 14:33:10 +0000
Message-ID: <570163.patch.08c08d66ad1a@nixpkgs.nixlore.dev>
In-Reply-To: <570163@nixpkgs.nixlore.dev>
References: <570163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570163/commits/08c08d66ad1a1b673bd8433fe20712960f87d6dd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 01c999a324ed0230b456935c14f232464af64a8a)
---
 pkgs/by-name/wd/wdisplays/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wd/wdisplays/package.nix b/pkgs/by-name/wd/wdisplays/package.nix
index 0b31a4f4b060..47c9130724e9 100644
--- a/pkgs/by-name/wd/wdisplays/package.nix
+++ b/pkgs/by-name/wd/wdisplays/package.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wdisplays";
-  version = "1.1.3";
+  version = "1.3.0";
 
   nativeBuildInputs = [
     meson
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "artizirk";
     repo = "wdisplays";
     rev = finalAttrs.version;
-    sha256 = "sha256-KabaW2BH4zAS0xWkzCM8YaAnP/hkZL7Wq3EARantRis=";
+    sha256 = "sha256-y8tE3R0kGWVSqPFcT8EX2PBIwpdnyAaxICyXJ4J9NCA=";
   };
 
   meta = {
