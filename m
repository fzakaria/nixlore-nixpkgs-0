From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scap-security-guide: 0.1.81 -> 0.1.82
Date: Tue, 01 Sep 2026 16:38:21 +0000
Message-ID: <558845.patch.e02a1ffdba01@nixpkgs.nixlore.dev>
In-Reply-To: <558845@nixpkgs.nixlore.dev>
References: <558845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558845/commits/e02a1ffdba01b20b7ea6f86b37c7fc716d2cac24
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scap-security-guide/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scap-security-guide/package.nix b/pkgs/by-name/sc/scap-security-guide/package.nix
index c3e3fa5671fe..10826a3cf1d6 100644
--- a/pkgs/by-name/sc/scap-security-guide/package.nix
+++ b/pkgs/by-name/sc/scap-security-guide/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "scap-security-guide";
-  version = "0.1.81";
+  version = "0.1.82";
 
   src = fetchFromGitHub {
     owner = "ComplianceAsCode";
     repo = "content";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7avUwROLJeuS2FY3WIbtYL2tyh4DRMVwL7XL4D1gJGo=";
+    hash = "sha256-vr5z576hfYW4EUl2dTiJZ9vunzn0XVHDDLdqxaIQCCs=";
   };
 
   postPatch = ''
