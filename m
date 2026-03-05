From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtox: 1.18.3 -> 1.18.5
Date: Thu, 05 Mar 2026 16:12:39 +0000
Message-ID: <496933.patch.22fc2ab1e57e@nixpkgs.nixlore.dev>
In-Reply-To: <496933@nixpkgs.nixlore.dev>
References: <496933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496933/commits/22fc2ab1e57e3558b041aff42c32ed94635f4526
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qt/qtox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qt/qtox/package.nix b/pkgs/by-name/qt/qtox/package.nix
index edca7a105cd3..c12e9427e961 100644
--- a/pkgs/by-name/qt/qtox/package.nix
+++ b/pkgs/by-name/qt/qtox/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qtox";
-  version = "1.18.3";
+  version = "1.18.5";
 
   src = fetchFromGitHub {
     owner = "TokTok";
     repo = "qTox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5pH39NsJdt4+ldlbpkvA0n/X/LkEUEv4UL1K/W3BqmM=";
+    hash = "sha256-A+jHcvK/8aDTcKluaBKFgEQbxDhE3DdGu233nYLIgmc=";
   };
 
   buildInputs = [
