From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rom: 0.6.1 -> 0.6.2
Date: Mon, 30 Nov 2026 13:45:38 +0000
Message-ID: <595570.patch.8b51a1044d3b@nixpkgs.nixlore.dev>
In-Reply-To: <595570@nixpkgs.nixlore.dev>
References: <595570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595570/commits/8b51a1044d3b4fda9bc1bc69055853fdaeddad9a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rom/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/rom/package.nix b/pkgs/by-name/ro/rom/package.nix
index 3642f5182af5..e6ac4a66549c 100644
--- a/pkgs/by-name/ro/rom/package.nix
+++ b/pkgs/by-name/ro/rom/package.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rom";
-  version = "0.6.1";
+  version = "0.6.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "manic-systems";
     repo = "rom";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KRYqHqIOlfcpkxDTQJT7FDlmNpucexRlgWF24AvajuI=";
+    hash = "sha256-NbXo/IRrHKsDzfx4LcuAknl8yE0bQgaKy6PurVjDd7M=";
   };
 
-  cargoHash = "sha256-XcFgDZQQGY9HMGEf6K8RSEOS5bRcjo4wdWIrlbMOhtw=";
+  cargoHash = "sha256-KfuWCnh8O6/z5HOh+k+QYWpE+JFGUhM7U8VcTNpoiaI=";
 
   passthru.updateScript = nix-update-script { };
 
