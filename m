From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_wanderer:_0.21.1_=E2=86=92_0.21.2?=
Date: Mon, 26 Oct 2026 20:25:29 +0000
Message-ID: <579381.patch.cda4bba5262b@nixpkgs.nixlore.dev>
In-Reply-To: <579381@nixpkgs.nixlore.dev>
References: <579381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579381/commits/cda4bba5262b01042f8cc6f7f6a2ff4e0e201003
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wanderer/package.nix | 6 +++---
 pkgs/by-name/wa/wanderer/web.nix     | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wa/wanderer/package.nix b/pkgs/by-name/wa/wanderer/package.nix
index 3754385b36af..1bfaa965f65f 100644
--- a/pkgs/by-name/wa/wanderer/package.nix
+++ b/pkgs/by-name/wa/wanderer/package.nix
@@ -9,18 +9,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "wanderer";
-  version = "0.21.1";
+  version = "0.21.2";
 
   src = fetchFromGitHub {
     owner = "open-wanderer";
     repo = "wanderer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SFHSRDvGxNlnBLSNsHY3B83eQKuffIhTvvwUCYjsBiE=";
+    hash = "sha256-7B0dSbErdkxPiG+k9CKXiEA+ZYKXEvOwsRvk5jkE1kc=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/db";
 
-  vendorHash = "sha256-70tr+t7R1B0maLuu01HaFgANSbN6Rr2PUxcFjc/5xw0=";
+  vendorHash = "sha256-x7NdRBCpDQQ2vvi7sdFevmwi1BxphoqfNK5r6AZExLM=";
 
   postInstall = ''
     mv $out/bin/pocketbase $out/bin/wanderer
diff --git a/pkgs/by-name/wa/wanderer/web.nix b/pkgs/by-name/wa/wanderer/web.nix
index 25f2ab3f968a..470830f7c533 100644
--- a/pkgs/by-name/wa/wanderer/web.nix
+++ b/pkgs/by-name/wa/wanderer/web.nix
@@ -15,7 +15,7 @@ buildNpmPackage {
 
   sourceRoot = "${wanderer.src.name}/web";
 
-  npmDepsHash = "sha256-Rqy1n60BX0qziMuDznSqz9KxEFa5Yz510npS9IZ3ZkM=";
+  npmDepsHash = "sha256-bF9Govuka//BaRMXYfyTfbyeaq6PPU2kI1KvO5SCxc0=";
   npmDepsFetcherVersion = 2;
 
   nativeBuildInputs = [ makeWrapper ];
