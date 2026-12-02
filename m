From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dynamips: 0.2.25 -> 0.2.26
Date: Wed, 02 Dec 2026 03:43:38 +0000
Message-ID: <596403.patch.7c1feae9801f@nixpkgs.nixlore.dev>
In-Reply-To: <596403@nixpkgs.nixlore.dev>
References: <596403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596403/commits/7c1feae9801fccc80facc0dba863d5e33daf9069
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 88a90335d0db41f19ae8ef587c7e8d2a9d9885ff)
---
 pkgs/by-name/dy/dynamips/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dy/dynamips/package.nix b/pkgs/by-name/dy/dynamips/package.nix
index da8f6ed5137a..03d50262497a 100644
--- a/pkgs/by-name/dy/dynamips/package.nix
+++ b/pkgs/by-name/dy/dynamips/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dynamips";
-  version = "0.2.25";
+  version = "0.2.26";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "GNS3";
     repo = "dynamips";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ms7MtMeGbfPIzhfSgSj7KkTaFhr+fuLz1cOKFHrjchQ=";
+    hash = "sha256-qLoHfliO6ejCM1icdIpN9md9VV5B3ndrMWdNybDH5D4=";
   };
 
   nativeBuildInputs = [
