From: "Claude" <noreply@anthropic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] fbthrift: 2025.10.13.00 -> 2026.01.19.00
Date: Tue, 20 Jan 2026 02:26:22 +0000
Message-ID: <481833.patch.b06b73f81b0d@nixpkgs.nixlore.dev>
In-Reply-To: <481833@nixpkgs.nixlore.dev>
References: <481833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481833/commits/b06b73f81b0d1e0c1b6f2387a335e901e162ec9c
X-GitHub-Login: ptarjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebook/fbthrift/compare/refs/tags/v2025.10.13.00...refs/tags/v2026.01.19.00
---
 pkgs/by-name/fb/fbthrift/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fb/fbthrift/package.nix b/pkgs/by-name/fb/fbthrift/package.nix
index 7eeb083253f4..ad1870ec19ac 100644
--- a/pkgs/by-name/fb/fbthrift/package.nix
+++ b/pkgs/by-name/fb/fbthrift/package.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fbthrift";
-  version = "2025.10.13.00";
+  version = "2026.01.19.00";
 
   outputs = [
     # Trying to split this up further into `bin`, `out`, and `dev`
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebook";
     repo = "fbthrift";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6Vlmb7PfPl9hyJkpH0vsF4mjNTOxd4lu8CWPE0rRvVo=";
+    hash = "sha256-jx2jSMeoRBYG7xCWKTzaIpNjrGnbPLiR9vQVO7m3if0=";
   };
 
   patches = [
