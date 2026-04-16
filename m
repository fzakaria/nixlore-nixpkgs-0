From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] huion-switcher: 0.5.0 -> 0.6.0
Date: Thu, 16 Apr 2026 18:39:06 +0000
Message-ID: <510676.patch.4a84a888325c@nixpkgs.nixlore.dev>
In-Reply-To: <510676@nixpkgs.nixlore.dev>
References: <510676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510676/commits/4a84a888325c02707b8f42fccc9098fd1a4291be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/huion-switcher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/huion-switcher/package.nix b/pkgs/by-name/hu/huion-switcher/package.nix
index c2e8d27461dd..6fd474a1eab0 100644
--- a/pkgs/by-name/hu/huion-switcher/package.nix
+++ b/pkgs/by-name/hu/huion-switcher/package.nix
@@ -12,13 +12,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "huion-switcher";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "whot";
     repo = "huion-switcher";
     tag = finalAttrs.version;
-    hash = "sha256-+cMvBVtJPbsJhEmOh3SEXZrVwp9Uuvx6QmUCcpenS20=";
+    hash = "sha256-tdXebOUTu/O1piLt9VJaR1KC2J5tzdNh2rcy80vYtZ0=";
   };
 
   buildInputs = [ udev ];
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     udevCheckHook
   ];
 
-  cargoHash = "sha256-yj55FMdf91ZG95yuMt3dQFhUjYM0/sUfFKB+W+5xEfo=";
+  cargoHash = "sha256-H/E3qE9ELZQPxfO6DYEGksl6mACMCYYGJ8CysBS6+/c=";
 
   postInstall = ''
     mv huion-switcher.{man,1}
