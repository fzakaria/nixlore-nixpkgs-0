From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scalable-cli: 1.1.0 -> 1.2.0
Date: Sat, 24 Oct 2026 04:11:02 +0000
Message-ID: <578160.patch.09395d3dd90c@nixpkgs.nixlore.dev>
In-Reply-To: <578160@nixpkgs.nixlore.dev>
References: <578160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578160/commits/09395d3dd90c00e3aef2dc1c14e9b616136932cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scalable-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scalable-cli/package.nix b/pkgs/by-name/sc/scalable-cli/package.nix
index 7a2018c9b8d9..f9293d2a5f56 100644
--- a/pkgs/by-name/sc/scalable-cli/package.nix
+++ b/pkgs/by-name/sc/scalable-cli/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "scalable-cli";
-  version = "1.1.0";
+  version = "1.2.0";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ScalableCapital";
     repo = "scalable-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CFMA17VarZwyPDZmTWj3RWtGpIFEGtJzW8ez5D7jjR0=";
+    hash = "sha256-I3M0gYJojhPEF709DBFfrtQr1HgmBrQIlQrh+325Yng=";
   };
 
-  cargoHash = "sha256-O8ojroRxbR2rJUIcoyzol1UK0HUPjS6+3k1GDlIQxxs=";
+  cargoHash = "sha256-3790d4hzLQdNzTgmq+w5kMaIlK/qINzyKMQAQd78Eog=";
 
   buildFeatures = [ "channel-prod" ];
 
