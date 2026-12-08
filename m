From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perfetto{,-sdk}: 59.1 -> 59.2
Date: Tue, 08 Dec 2026 13:34:17 +0000
Message-ID: <599248.patch.91b229f1df41@nixpkgs.nixlore.dev>
In-Reply-To: <599248@nixpkgs.nixlore.dev>
References: <599248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599248/commits/91b229f1df4109f0a44f5023f608592a34ee8a73
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/perfetto/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/perfetto/package.nix b/pkgs/by-name/pe/perfetto/package.nix
index cb3cc77e2456..4b9136c7da0a 100644
--- a/pkgs/by-name/pe/perfetto/package.nix
+++ b/pkgs/by-name/pe/perfetto/package.nix
@@ -95,7 +95,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "perfetto";
-  version = "59.1";
+  version = "59.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -104,7 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "google";
     repo = "perfetto";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-411TMDlo9nDbr4RHO772zDJMxHW+cqjw+58RsMplbY8=";
+    hash = "sha256-nLNCXU388saxREO/IbH95ChhnPFsk1keLR2KnLOAPsk=";
   };
 
   outputs = [
