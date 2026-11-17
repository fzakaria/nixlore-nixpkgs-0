From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scalable-cli: 1.2.0 -> 1.3.0
Date: Tue, 17 Nov 2026 01:56:44 +0000
Message-ID: <589280.patch.47fe7171f5f7@nixpkgs.nixlore.dev>
In-Reply-To: <589280@nixpkgs.nixlore.dev>
References: <589280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589280/commits/47fe7171f5f7a613e87b0072407b8beddefee930
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scalable-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scalable-cli/package.nix b/pkgs/by-name/sc/scalable-cli/package.nix
index 3b836244f8f3..5b719376c25e 100644
--- a/pkgs/by-name/sc/scalable-cli/package.nix
+++ b/pkgs/by-name/sc/scalable-cli/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "scalable-cli";
-  version = "1.2.0";
+  version = "1.3.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ScalableCapital";
     repo = "scalable-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-I3M0gYJojhPEF709DBFfrtQr1HgmBrQIlQrh+325Yng=";
+    hash = "sha256-hK+4cBnwFsP3rjVnkR1+SQtCf1hE8a+QeowWKX1m7E4=";
   };
 
-  cargoHash = "sha256-3790d4hzLQdNzTgmq+w5kMaIlK/qINzyKMQAQd78Eog=";
+  cargoHash = "sha256-QZKy/W75y6yeBRg0CkYEfx0aawK0xirICiucE1SBt8Y=";
 
   buildFeatures = [ "channel-prod" ];
 
