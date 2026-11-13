From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kcl-kafka: 0.19.0 -> 0.20.0
Date: Fri, 13 Nov 2026 14:05:20 +0000
Message-ID: <587694.patch.39de32344485@nixpkgs.nixlore.dev>
In-Reply-To: <587694@nixpkgs.nixlore.dev>
References: <587694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587694/commits/39de32344485b92d225c7ed928f9e9fc2732a13d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kc/kcl-kafka/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kc/kcl-kafka/package.nix b/pkgs/by-name/kc/kcl-kafka/package.nix
index 8040c58159b5..e0abc715aefb 100644
--- a/pkgs/by-name/kc/kcl-kafka/package.nix
+++ b/pkgs/by-name/kc/kcl-kafka/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kcl-kafka";
-  version = "0.19.0";
+  version = "0.20.0";
 
   src = fetchFromGitHub {
     owner = "twmb";
     repo = "kcl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dZb0NiT7K6V7itG/G8Zazl29N9Um2j6sPYU70XPXLCc=";
+    hash = "sha256-yqkhc+4wwiQ0ZbwtFNcGMmwS3Pzw2AAhRwpTxy2Yix4=";
   };
 
-  vendorHash = "sha256-u037xAngVhFe9MK+IVk85TNiZzqVzSNmuuI8sz/fya4=";
+  vendorHash = "sha256-+AoXU2kN+qfEzMRbcb3PK+g5D14fHE/IQEcjG2/uYtQ=";
 
   subPackages = [ "." ];
 
