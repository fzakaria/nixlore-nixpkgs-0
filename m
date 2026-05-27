From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xenia-canary: 0-unstable-2026-05-03 -> 0-unstable-2026-05-26
Date: Wed, 27 May 2026 12:42:47 +0000
Message-ID: <524829.patch.72895ae871f9@nixpkgs.nixlore.dev>
In-Reply-To: <524829@nixpkgs.nixlore.dev>
References: <524829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524829/commits/72895ae871f95e1ac41c1f96f8bbd9faf0ec45a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xenia-canary/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xe/xenia-canary/package.nix b/pkgs/by-name/xe/xenia-canary/package.nix
index f86b3bfff276..927b312ed8ae 100644
--- a/pkgs/by-name/xe/xenia-canary/package.nix
+++ b/pkgs/by-name/xe/xenia-canary/package.nix
@@ -33,14 +33,14 @@ let
 in
 llvmPackages_20.stdenv.mkDerivation {
   pname = "xenia-canary";
-  version = "0-unstable-2026-05-03";
+  version = "0-unstable-2026-05-26";
 
   src = fetchFromGitHub {
     owner = "xenia-canary";
     repo = "xenia-canary";
     fetchSubmodules = true;
-    rev = "9467c77f0825f3f8156038ef1a03e27b6c727393";
-    hash = "sha256-hGr8KJcvLkluup5FN+MW7+ciuztgGO+SyTvKXYSHeIk=";
+    rev = "29311ddcdd79c0de0817cb74c31e4f80565bbc24";
+    hash = "sha256-wqsIaDODk537rnxIs2tkj/gxBubMngEIm7Q2uW4jsJQ=";
   };
 
   dontConfigure = true;
