From: "Mr-Stoneman" <mrstoneman@sten.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zapp: 1.0.1 -> 1.0.2
Date: Fri, 10 Jul 2026 11:19:09 +0000
Message-ID: <540293.patch.3a3dac378e1b@nixpkgs.nixlore.dev>
In-Reply-To: <540293@nixpkgs.nixlore.dev>
References: <540293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540293/commits/3a3dac378e1b136ad35cf1dbb11473798b8bbd4b
X-GitHub-Login: Mr-Stoneman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zapp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/za/zapp/package.nix b/pkgs/by-name/za/zapp/package.nix
index 434e70381090..78d11a1d6d6b 100644
--- a/pkgs/by-name/za/zapp/package.nix
+++ b/pkgs/by-name/za/zapp/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zapp";
-  version = "1.0.1";
+  version = "1.0.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "zsa";
     repo = "zapp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KhWL+SsN1z9qpxwHpaqRo3qAk7xAOHVkRAOa02Q2Myc=";
+    hash = "sha256-K+L8Hyw8BFyYoHGofRJrZqwTwth3Q2ypAq3uj8rO57I=";
   };
 
   nativeBuildInputs = [
@@ -31,7 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     udev
   ];
 
-  cargoHash = "sha256-gDyNwHrMdNQdKdr9RGfwFAU8IaUlGrlJxV0WClQ25JM=";
+  cargoHash = "sha256-4MhPi6Ej37M+O7OE5sgzS7zhUhgawLEwxkNRSadwVcI=";
   passthru.updateScript = nix-update-script { };
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
