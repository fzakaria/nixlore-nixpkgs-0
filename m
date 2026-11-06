From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seconlay: 0-unstable-2026-10-22 -> 0-unstable-2026-11-05
Date: Fri, 06 Nov 2026 11:00:23 +0000
Message-ID: <583973.patch.ebbe6ea3d084@nixpkgs.nixlore.dev>
In-Reply-To: <583973@nixpkgs.nixlore.dev>
References: <583973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583973/commits/ebbe6ea3d0848562ab1d5c06c5811bd5c98f6aba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seconlay/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/seconlay/package.nix b/pkgs/by-name/se/seconlay/package.nix
index 3552b9fc802a..cf78b398e120 100644
--- a/pkgs/by-name/se/seconlay/package.nix
+++ b/pkgs/by-name/se/seconlay/package.nix
@@ -12,14 +12,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "seconlay";
-  version = "0-unstable-2026-10-22";
+  version = "0-unstable-2026-11-05";
 
   src = fetchFromGitLab {
     group = "alasca.cloud";
     owner = "scl";
     repo = "scl-management";
-    rev = "f4307a2b0614088a6aad73a1444615524be0f847";
-    hash = "sha256-6UOLUwiDtwwAZTdVF8m3rgskN1Hk/SH8tWQsz14y2XE=";
+    rev = "1c53094b0a3934b43c514372bff934b6b9be018f";
+    hash = "sha256-ZEzfyLgcItT9ScnbB2diKQQHpH6EWfyyrW3epjyfyew=";
   };
 
   cargoHash = "sha256-njFKZScbr+owYMsqvDwdDnwd4hzxHcPqPoElF0U1u7c=";
