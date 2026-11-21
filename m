From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtiofsd: 1.14.0 -> 1.15.0
Date: Sat, 21 Nov 2026 00:46:18 +0000
Message-ID: <591102.patch.a2fe8063e118@nixpkgs.nixlore.dev>
In-Reply-To: <591102@nixpkgs.nixlore.dev>
References: <591102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591102/commits/a2fe8063e11897726f5558ab7c125196db5ea353
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/virtiofsd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/virtiofsd/package.nix b/pkgs/by-name/vi/virtiofsd/package.nix
index f9eea1b8c735..f539d0438ba8 100644
--- a/pkgs/by-name/vi/virtiofsd/package.nix
+++ b/pkgs/by-name/vi/virtiofsd/package.nix
@@ -10,18 +10,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "virtiofsd";
-  version = "1.14.0";
+  version = "1.15.0";
 
   src = fetchFromGitLab {
     owner = "virtio-fs";
     repo = "virtiofsd";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-NeqeSqPeD3hjAcbck+g8bmarbUL1Nks8AMAi/WxwzwY=";
+    hash = "sha256-itgICmROSz+5fjqDHy1S3Bp8CPyOaoFgvOkJvboDeB0=";
   };
 
   separateDebugInfo = true;
 
-  cargoHash = "sha256-7byiMT2/jf0R7zHr/HBeXKk2T+OQhlVhZ9QJHlEY/Ao=";
+  cargoHash = "sha256-bC2QJRuLsPkgZ6hf+Isli/UoVtyjDbhoj1R6sdo32/w=";
 
   env = {
     LIBCAPNG_LIB_PATH = "${lib.getLib libcap_ng}/lib";
