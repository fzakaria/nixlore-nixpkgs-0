From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/43] pgscv: 0.15.4 -> 0.15.5
Date: Thu, 26 Nov 2026 08:15:02 +0000
Message-ID: <593487.patch.41f9d42abc41@nixpkgs.nixlore.dev>
In-Reply-To: <593487@nixpkgs.nixlore.dev>
References: <593487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593487/commits/41f9d42abc416f9d625c1baa9bdd246cc36559ed
X-GitHub-Login: MashyBasker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgscv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pg/pgscv/package.nix b/pkgs/by-name/pg/pgscv/package.nix
index 1c9c0dabc345..d9f5270575d3 100644
--- a/pkgs/by-name/pg/pgscv/package.nix
+++ b/pkgs/by-name/pg/pgscv/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "pgscv";
-  version = "0.15.4";
+  version = "0.15.5";
 
   src = fetchFromGitHub {
     owner = "CHERTS";
     repo = "pgscv";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CZc3JSiUYnDNHsQUweAev1wf3qW4rsdAC0WF7JPPEfo=";
+    hash = "sha256-L55GB57+Dy6L7pc4dOxnBk8vdzWAVJ+6RroE5zezEog=";
   };
 
-  vendorHash = "sha256-lMyC2MLc12IxqO6rR/a6h639wCm5qsg4+8gnjJDL7eg=";
+  vendorHash = "sha256-aThyJ3utOLCvlnGPxK96nnxW3Y4892OL/SfSATcxeno=";
 
   ldflags = [
     "-X=main.appName=pgscv"
