From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seconlay: 0-unstable-2026-11-05 -> 0-unstable-2026-11-14
Date: Wed, 18 Nov 2026 10:38:16 +0000
Message-ID: <589877.patch.f229a892a700@nixpkgs.nixlore.dev>
In-Reply-To: <589877@nixpkgs.nixlore.dev>
References: <589877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589877/commits/f229a892a70034cc95cc7b9fd1830cf190d938fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seconlay/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/seconlay/package.nix b/pkgs/by-name/se/seconlay/package.nix
index cf78b398e120..38d9201a2585 100644
--- a/pkgs/by-name/se/seconlay/package.nix
+++ b/pkgs/by-name/se/seconlay/package.nix
@@ -12,14 +12,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "seconlay";
-  version = "0-unstable-2026-11-05";
+  version = "0-unstable-2026-11-14";
 
   src = fetchFromGitLab {
     group = "alasca.cloud";
     owner = "scl";
     repo = "scl-management";
-    rev = "1c53094b0a3934b43c514372bff934b6b9be018f";
-    hash = "sha256-ZEzfyLgcItT9ScnbB2diKQQHpH6EWfyyrW3epjyfyew=";
+    rev = "b28c06cfeaad0ca8477b3104c851fd395a890103";
+    hash = "sha256-apkl8cAQtUI/iQi/N1ZRHP4T4UG9ZMurhVYaoZNgRjE=";
   };
 
   cargoHash = "sha256-njFKZScbr+owYMsqvDwdDnwd4hzxHcPqPoElF0U1u7c=";
