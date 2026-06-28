From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highs: 1.16.0 -> 1.16.1
Date: Sun, 28 Jun 2026 16:19:02 +0000
Message-ID: <536356.patch.81a018a002a6@nixpkgs.nixlore.dev>
In-Reply-To: <536356@nixpkgs.nixlore.dev>
References: <536356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536356/commits/81a018a002a66cf6cf0d35590f6f4ff3ad3f3fec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/highs/package.nix b/pkgs/by-name/hi/highs/package.nix
index 54d117375cb9..956349f881a1 100644
--- a/pkgs/by-name/hi/highs/package.nix
+++ b/pkgs/by-name/hi/highs/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "highs";
-  version = "1.16.0";
+  version = "1.16.1";
 
   src = fetchFromGitHub {
     owner = "ERGO-Code";
     repo = "HiGHS";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kbkSlzIcgQx1cxY5BbHtzsBENtbMpYKmRAk0o1GkEuA=";
+    hash = "sha256-MC+8CG2P1UDfAm0mwdr7NTCS6Bs2rsB0622kKMJk83A=";
   };
 
   strictDeps = true;
