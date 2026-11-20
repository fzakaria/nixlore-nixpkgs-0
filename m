From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mint-l-theme: 2.0.10 -> 2.0.11
Date: Fri, 20 Nov 2026 13:35:40 +0000
Message-ID: <590862.patch.a070a76a80b0@nixpkgs.nixlore.dev>
In-Reply-To: <590862@nixpkgs.nixlore.dev>
References: <590862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590862/commits/a070a76a80b005d6544852acf1b6bbc9ad5b428c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mint-l-theme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mint-l-theme/package.nix b/pkgs/by-name/mi/mint-l-theme/package.nix
index f52e9adbaf44..418e9c5a00af 100644
--- a/pkgs/by-name/mi/mint-l-theme/package.nix
+++ b/pkgs/by-name/mi/mint-l-theme/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "mint-l-theme";
-  version = "2.0.10";
+  version = "2.0.11";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "mint-l-theme";
     tag = finalAttrs.version;
-    hash = "sha256-Es69RjHMTGJ3NGaRY/mmF6RI5JAofzJisx4EolvhFlA=";
+    hash = "sha256-fShC/lGQSaJtlecGLaYuCPDOLX5jOxBn4erC7DzKNOk=";
   };
 
   nativeBuildInputs = [
