From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runme: 3.17.4 -> 3.17.8
Date: Sat, 14 Nov 2026 23:35:35 +0000
Message-ID: <588396.patch.14ed3f4f074b@nixpkgs.nixlore.dev>
In-Reply-To: <588396@nixpkgs.nixlore.dev>
References: <588396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588396/commits/14ed3f4f074b5df489687b22eea992aaac9ca82d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/runme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/runme/package.nix b/pkgs/by-name/ru/runme/package.nix
index c93b901e3525..2a819e87f4eb 100644
--- a/pkgs/by-name/ru/runme/package.nix
+++ b/pkgs/by-name/ru/runme/package.nix
@@ -13,16 +13,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "runme";
-  version = "3.17.4";
+  version = "3.17.8";
 
   src = fetchFromGitHub {
     owner = "runmedev";
     repo = "runme";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Pj9VYmea6MApzncRgyvQQopEWnYZruSBehAJc+xyxeM=";
+    hash = "sha256-QWyI30pQTe3VrnmhWiMj5bbOnN23YbEhb9FcV4Tq5A0=";
   };
 
-  vendorHash = "sha256-46RVgprlZd5UwpqLCIEWjR9rLzVBL+HnkhQDPL3Tguw=";
+  vendorHash = "sha256-ZOXC3d6vVnpPR/9pdmfmGc1qJbW/Gpow1Gt47Yw0om4=";
 
   nativeBuildInputs = [
     installShellFiles
