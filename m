From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] theclicker: 0.3.0 -> 0.3.1
Date: Wed, 07 Jan 2026 20:37:34 +0000
Message-ID: <477862.patch.f4e6d94503a3@nixpkgs.nixlore.dev>
In-Reply-To: <477862@nixpkgs.nixlore.dev>
References: <477862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477862/commits/f4e6d94503a3fa47c7e4319df3819a130337e6d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theclicker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/th/theclicker/package.nix b/pkgs/by-name/th/theclicker/package.nix
index 26b27855a9bf..589b4fb37ea3 100644
--- a/pkgs/by-name/th/theclicker/package.nix
+++ b/pkgs/by-name/th/theclicker/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "theclicker";
-  version = "0.3.0";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "konkitoman";
     repo = "autoclicker";
     tag = finalAttrs.version;
-    hash = "sha256-KhPSsLb5lg93WOI2JAbwSsM6x0A7t4ZNq2yGYg1Sqy0=";
+    hash = "sha256-iD9v0HY/2Q0oeUmJwyfXNuEsmIJDV2M+dzpJ1z6TaF0=";
   };
 
-  cargoHash = "sha256-H0S1nP7EaNEougscmmelsY5CC7yHwXGhHGkY4vOZqho=";
+  cargoHash = "sha256-YdeAG6+p/8MzvqEAyfzGktmnxw7hGvV/gGFg6uMwD5A=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
