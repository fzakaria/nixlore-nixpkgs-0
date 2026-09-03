From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libweaver: 0-unstable-2026-07-25 -> 0-unstable-2026-08-21
Date: Thu, 03 Sep 2026 00:36:22 +0000
Message-ID: <559334.patch.7a47b44afddf@nixpkgs.nixlore.dev>
In-Reply-To: <559334@nixpkgs.nixlore.dev>
References: <559334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559334/commits/7a47b44afddfd4f748e1e8b5107e4b3a2ac69a46
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libweaver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libweaver/package.nix b/pkgs/by-name/li/libweaver/package.nix
index 575cbf400b18..2522c8f77765 100644
--- a/pkgs/by-name/li/libweaver/package.nix
+++ b/pkgs/by-name/li/libweaver/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libweaver";
-  version = "0-unstable-2026-07-25";
+  version = "0-unstable-2026-08-21";
 
   src = fetchFromGitHub {
     owner = "isledecomp";
     repo = "SIEdit";
-    rev = "abb6d47139d7a03c5c1bad9b89e2267849e27904";
-    hash = "sha256-T+w8aR/W19bVsK+cFWZpbB4uhPcE27Yz2yMbhzzMNnA=";
+    rev = "52083bec8e9f413d005a272ae1bdba00641f33b7";
+    hash = "sha256-GHlJFHQ1WZFvSf8sr5jLiXRUeBrQQS2rsxsRLVSl3qo=";
   };
 
   strictDeps = true;
