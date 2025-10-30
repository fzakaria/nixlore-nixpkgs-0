From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] warp-plus: 1.2.6-unstable-2025-08-13 -> 1.2.6-unstable-2025-09-13
Date: Thu, 30 Oct 2025 06:29:16 +0000
Message-ID: <456920.patch.3ecc2f916d0c@nixpkgs.nixlore.dev>
In-Reply-To: <456920@nixpkgs.nixlore.dev>
References: <456920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456920/commits/3ecc2f916d0c70245d430a42af7cdaa1ae431e3d
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0786c504c9562d93df95f6a8293b84340c77c777)
---
 pkgs/by-name/wa/warp-plus/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/warp-plus/package.nix b/pkgs/by-name/wa/warp-plus/package.nix
index 760aeec0a1ec..d8a12f381140 100644
--- a/pkgs/by-name/wa/warp-plus/package.nix
+++ b/pkgs/by-name/wa/warp-plus/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule rec {
   pname = "warp-plus";
-  version = "1.2.6-unstable-2025-08-13";
+  version = "1.2.6-unstable-2025-09-13";
 
   src = fetchFromGitHub {
     owner = "bepass-org";
     repo = "warp-plus";
-    rev = "08d43e9e4c079534e47ba19fb2965c968c9621b2";
-    hash = "sha256-MHz8b1whSzUJO0YogxMPuXMaQRfR+xxSYhFxq412EmE=";
+    rev = "4af9b2abfc4e79dceea41ac577f1683f62f57b8c";
+    hash = "sha256-7i/06Qn+BRH/bWel9OvgVUAZZSwL2Euv179JDJNn2EE=";
   };
 
   vendorHash = "sha256-GmxiQk50iQoH2J/qUVvl9RBz6aIQp8RURqTzrl6NdCY=";
