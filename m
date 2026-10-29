From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mint-l-theme: 2.0.9 -> 2.0.10
Date: Thu, 29 Oct 2026 01:16:23 +0000
Message-ID: <580335.patch.c0e19daa4b4f@nixpkgs.nixlore.dev>
In-Reply-To: <580335@nixpkgs.nixlore.dev>
References: <580335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580335/commits/c0e19daa4b4f4e133cc68aa92a9e1f414b125164
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mint-l-theme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mint-l-theme/package.nix b/pkgs/by-name/mi/mint-l-theme/package.nix
index 19405d1a3666..f52e9adbaf44 100644
--- a/pkgs/by-name/mi/mint-l-theme/package.nix
+++ b/pkgs/by-name/mi/mint-l-theme/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "mint-l-theme";
-  version = "2.0.9";
+  version = "2.0.10";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "mint-l-theme";
     tag = finalAttrs.version;
-    hash = "sha256-RLCxWKLmEibYOfLQrtHZ1Dh1mRhDdwo5sbcOpqRvCXM=";
+    hash = "sha256-Es69RjHMTGJ3NGaRY/mmF6RI5JAofzJisx4EolvhFlA=";
   };
 
   nativeBuildInputs = [
