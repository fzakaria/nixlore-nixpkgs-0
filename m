From: "Thomas Gerbet" <thomas.gerbet@3ds.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haveged: 1.9.20 -> 1.9.21
Date: Tue, 19 May 2026 13:18:28 +0000
Message-ID: <521942.patch.184da5f11ce3@nixpkgs.nixlore.dev>
In-Reply-To: <521942@nixpkgs.nixlore.dev>
References: <521942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521942/commits/184da5f11ce3b04e90b7e09c2896bc93bd832369
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-41054 (LPE).

https://github.com/jirka-h/haveged/releases/tag/v1.9.21
https://www.openwall.com/lists/oss-security/2026/05/19/3
---
 pkgs/by-name/ha/haveged/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/haveged/package.nix b/pkgs/by-name/ha/haveged/package.nix
index e12e8795cd76..699033980088 100644
--- a/pkgs/by-name/ha/haveged/package.nix
+++ b/pkgs/by-name/ha/haveged/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "haveged";
-  version = "1.9.20";
+  version = "1.9.21";
 
   src = fetchFromGitHub {
     owner = "jirka-h";
     repo = "haveged";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-7ymilQktEsCUTujGC2KTXN5LI2KQRbAd/4tEMxOZxpo=";
+    hash = "sha256-ldJsB09xgACCI9ne10gxr2T2f20aVPXJXea32hoCYP8=";
   };
 
   strictDeps = true;
