From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comaps: 2026.08.31-14 -> 2026.09.23-2-car
Date: Sat, 19 Sep 2026 19:45:57 +0000
Message-ID: <565024.patch.992595911a4b@nixpkgs.nixlore.dev>
In-Reply-To: <565024@nixpkgs.nixlore.dev>
References: <565024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565024/commits/992595911a4bc2ede319f9c7e20db760a5c8f9f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comaps/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/comaps/package.nix b/pkgs/by-name/co/comaps/package.nix
index 151d30630f3e..d78e885a2778 100644
--- a/pkgs/by-name/co/comaps/package.nix
+++ b/pkgs/by-name/co/comaps/package.nix
@@ -60,7 +60,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "comaps";
-  version = "2026.08.31-14";
+  version = "2026.09.23-2-car";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "comaps";
     repo = "comaps";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mnLvDuXCi7guw0vU3TnqmvvgB1l7mN/AKwtF/79LGd4=";
+    hash = "sha256-qq/UTR3GCo5oh9DT0rGbkbLVQy2Uzl8mIm+bCipsKV4=";
     fetchSubmodules = true;
   };
 
