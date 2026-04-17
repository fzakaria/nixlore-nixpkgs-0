From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aegis-rs: 0.5.0 -> 0.5.1
Date: Fri, 17 Apr 2026 03:18:00 +0000
Message-ID: <510776.patch.3472a2261d4c@nixpkgs.nixlore.dev>
In-Reply-To: <510776@nixpkgs.nixlore.dev>
References: <510776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510776/commits/3472a2261d4c6992149ce04b7e7e68ab288ca413
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aegis-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ae/aegis-rs/package.nix b/pkgs/by-name/ae/aegis-rs/package.nix
index 353dad556495..4d5c02db0043 100644
--- a/pkgs/by-name/ae/aegis-rs/package.nix
+++ b/pkgs/by-name/ae/aegis-rs/package.nix
@@ -8,15 +8,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "aegis-rs";
-  version = "0.5.0";
+  version = "0.5.1";
 
   src = fetchFromGitHub {
     owner = "Granddave";
     repo = "aegis-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V6b9CDLjpyRb/MlbAswQ2kJFGeYDu9r2Y/8lBB+kLGc=";
+    hash = "sha256-XJmStg3SoT+vYVz7twCPjVLr0ayvF08h4WJfwY1qsYk=";
   };
-  cargoHash = "sha256-QYTmTJiwqslFM1VT+B+HtA8idvhKOPY4+ip/FqQGZ34=";
+  cargoHash = "sha256-4Uzar6NHC4RwnHvn9c/u+uU45EzXFvMBwjP60JOwcog=";
 
   passthru.updateScript = nix-update-script { };
 
