From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghr-cli: 0.9.1 -> 0.9.2
Date: Tue, 08 Dec 2026 16:40:50 +0000
Message-ID: <599484.patch.dfaded6a60d0@nixpkgs.nixlore.dev>
In-Reply-To: <599484@nixpkgs.nixlore.dev>
References: <599484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599484/commits/dfaded6a60d0051a0a2c00af3c41fc0b7fafd916
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghr-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/ghr-cli/package.nix b/pkgs/by-name/gh/ghr-cli/package.nix
index 919cb0089b32..612236d3ed25 100644
--- a/pkgs/by-name/gh/ghr-cli/package.nix
+++ b/pkgs/by-name/gh/ghr-cli/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ghr-cli";
-  version = "0.9.1";
+  version = "0.9.2";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "chenyukang";
     repo = "ghr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JxGJ0nOR/66Reg/1dd3jy7O4H/mK7CdoiFtR4+3Tjss=";
+    hash = "sha256-bNHWbJc7bErjBsf/x4cVtYKh+yinD63+O+zo4t7+Zbc=";
   };
 
-  cargoHash = "sha256-si8sQXC/F6PYYgGh7PT3jxKmLBzmp3QzlH1szYerA4k=";
+  cargoHash = "sha256-DJ+6x7f6DtHRUg0K07JrkVjtfdmcR5yXqcYguIcnQOo=";
 
   buildInputs = [ sqlite ];
 
