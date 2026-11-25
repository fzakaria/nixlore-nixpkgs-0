From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] nbytes: 0.1.4 -> 0.1.5
Date: Wed, 25 Nov 2026 06:29:45 +0000
Message-ID: <592855.patch.2557b028bbc9@nixpkgs.nixlore.dev>
In-Reply-To: <592855@nixpkgs.nixlore.dev>
References: <592855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592855/commits/2557b028bbc9955cf556892dd9ff67f261295f65
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a505a1e34f19f9d833d19076d9ebe0e8f49a764e)
---
 pkgs/by-name/nb/nbytes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nb/nbytes/package.nix b/pkgs/by-name/nb/nbytes/package.nix
index 145012080436..d16fd0806d96 100644
--- a/pkgs/by-name/nb/nbytes/package.nix
+++ b/pkgs/by-name/nb/nbytes/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nbytes";
-  version = "0.1.4";
+  version = "0.1.5";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "nodejs";
     repo = "nbytes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-etCRWjak7tKL6dKlQR7SD6HXx/mn/8gnR4l+CAjoQgA=";
+    hash = "sha256-D0RLpE/UWhqFVy7dR5UOy5O5K6kP5Al0P7NaoP5aIOM=";
   };
 
   outputs = [
