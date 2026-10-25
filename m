From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seconlay: 0-unstable-2026-10-08 -> 0-unstable-2026-10-22
Date: Sun, 25 Oct 2026 15:14:31 +0000
Message-ID: <578850.patch.2e01a782a8d3@nixpkgs.nixlore.dev>
In-Reply-To: <578850@nixpkgs.nixlore.dev>
References: <578850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578850/commits/2e01a782a8d3e4cc9994bb61079c75f0ebf9ead0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seconlay/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/seconlay/package.nix b/pkgs/by-name/se/seconlay/package.nix
index a914ec699f81..3552b9fc802a 100644
--- a/pkgs/by-name/se/seconlay/package.nix
+++ b/pkgs/by-name/se/seconlay/package.nix
@@ -12,14 +12,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "seconlay";
-  version = "0-unstable-2026-10-08";
+  version = "0-unstable-2026-10-22";
 
   src = fetchFromGitLab {
     group = "alasca.cloud";
     owner = "scl";
     repo = "scl-management";
-    rev = "bbdf7c5924e9e92a85b282789245092809eb211c";
-    hash = "sha256-6Q1Vi5JFGsc8RAk8HYmD+KvEFs89vTrsttrvuYQBHRo=";
+    rev = "f4307a2b0614088a6aad73a1444615524be0f847";
+    hash = "sha256-6UOLUwiDtwwAZTdVF8m3rgskN1Hk/SH8tWQsz14y2XE=";
   };
 
   cargoHash = "sha256-njFKZScbr+owYMsqvDwdDnwd4hzxHcPqPoElF0U1u7c=";
