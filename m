From: "Robert Sliwinski" <r@sliwi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] scap-security-guide: 0.1.82 -> 0.1.83
Date: Thu, 10 Dec 2026 20:00:34 +0000
Message-ID: <600474.patch.8bd347a7af72@nixpkgs.nixlore.dev>
In-Reply-To: <600474@nixpkgs.nixlore.dev>
References: <600474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600474/commits/8bd347a7af72b080aa406c09545da390453d1865
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ComplianceAsCode/content/releases/tag/v0.1.83
---
 pkgs/by-name/sc/scap-security-guide/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scap-security-guide/package.nix b/pkgs/by-name/sc/scap-security-guide/package.nix
index 10826a3cf1d6..5d23991636c1 100644
--- a/pkgs/by-name/sc/scap-security-guide/package.nix
+++ b/pkgs/by-name/sc/scap-security-guide/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "scap-security-guide";
-  version = "0.1.82";
+  version = "0.1.83";
 
   src = fetchFromGitHub {
     owner = "ComplianceAsCode";
     repo = "content";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vr5z576hfYW4EUl2dTiJZ9vunzn0XVHDDLdqxaIQCCs=";
+    hash = "sha256-UWLhWsfnmEV5s32GzC6hHp7QFEsxcIrMWm91eK8CEsg=";
   };
 
   postPatch = ''
