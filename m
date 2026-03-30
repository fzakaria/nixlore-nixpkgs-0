From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-gr: 1.4.5 -> 1.4.6
Date: Mon, 30 Mar 2026 06:27:33 +0000
Message-ID: <504906.patch.fe9a9b45d05f@nixpkgs.nixlore.dev>
In-Reply-To: <504906@nixpkgs.nixlore.dev>
References: <504906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504906/commits/fe9a9b45d05f7536371de9547846038c8ad8cfd6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-gr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-gr/package.nix b/pkgs/by-name/gi/git-gr/package.nix
index 7fa31b60e28c..fdfd2141f396 100644
--- a/pkgs/by-name/gi/git-gr/package.nix
+++ b/pkgs/by-name/gi/git-gr/package.nix
@@ -14,7 +14,7 @@ let
   canRunGitGr = stdenv.hostPlatform.emulatorAvailable buildPackages;
   gitGr = "${stdenv.hostPlatform.emulator buildPackages} $out/bin/git-gr";
   pname = "git-gr";
-  version = "1.4.5";
+  version = "1.4.6";
 in
 rustPlatform.buildRustPackage {
   inherit pname version;
@@ -23,12 +23,12 @@ rustPlatform.buildRustPackage {
     owner = "9999years";
     repo = "git-gr";
     tag = "v${version}";
-    hash = "sha256-8eZCJdGWuUk5l/OSmMVozL7SKyibtaZK3YlVzw/ZYsU=";
+    hash = "sha256-ihCwrM8Mt3cBxP5HIXYkvVwKt0CYUE8Ph1S62ztl0tE=";
   };
 
   buildFeatures = [ "clap_mangen" ];
 
-  cargoHash = "sha256-OyNdp9uskLXZEsMx9NcKwmkWgepUIAyi+woFYEK66OY=";
+  cargoHash = "sha256-j/qUWGzsODSsn/dbygN2mYHED3wvUDKEGu7nYcTUm90=";
 
   env.OPENSSL_NO_VENDOR = true;
 
