From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmsquic: 2.6.0 -> 2.6.1
Date: Fri, 28 Aug 2026 23:21:55 +0000
Message-ID: <557546.patch.a327fd2c8de6@nixpkgs.nixlore.dev>
In-Reply-To: <557546@nixpkgs.nixlore.dev>
References: <557546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557546/commits/a327fd2c8de60c5c370823ec185e41c4c046019e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmsquic/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libmsquic/package.nix b/pkgs/by-name/li/libmsquic/package.nix
index 7f1c1c1666f8..7edd25d3fd8a 100644
--- a/pkgs/by-name/li/libmsquic/package.nix
+++ b/pkgs/by-name/li/libmsquic/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libmsquic";
-  version = "2.6.0";
+  version = "2.6.1";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "msquic";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DdS/95hUk3FHIzlYRKMM/8W1NFHZ/YKSYARzdJmlAjA=";
+    hash = "sha256-hyyiFT3zMCzuSImsCIqiNxxOsIE51jA/OgsE2Xn7hrI=";
     fetchSubmodules = true;
   };
 
