From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] isa-l: 2.32.1 -> 2.32.1-post.1
Date: Thu, 05 Nov 2026 12:18:16 +0000
Message-ID: <583598.patch.52198345fd82@nixpkgs.nixlore.dev>
In-Reply-To: <583598@nixpkgs.nixlore.dev>
References: <583598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583598/commits/52198345fd82ea7de973ef0e360248215c3a6b25
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/intel/isa-l/releases/tag/v2.32.1-post.1
---
 pkgs/by-name/is/isa-l/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/is/isa-l/package.nix b/pkgs/by-name/is/isa-l/package.nix
index b089ee2ac1ba..01f708dacdba 100644
--- a/pkgs/by-name/is/isa-l/package.nix
+++ b/pkgs/by-name/is/isa-l/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "isa-l";
-  version = "2.32.1";
+  version = "2.32.1-post.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "intel";
     repo = "isa-l";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JizQXhfDCL8aWEv52TBuXw06HA/8t7Ram/q9vSp5/DI=";
+    hash = "sha256-/baYTZ1n8otKOHx89FIisb1jzOfu40oVcOtc7jze6bc=";
   };
 
   nativeBuildInputs = [
