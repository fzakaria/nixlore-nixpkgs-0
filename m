From: "Diego" <diego@strebel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goimapnotify: 2.5.2 -> 2.5.3
Date: Thu, 24 Jul 2025 09:50:48 +0000
Message-ID: <428007.patch.5d8732a714b1@nixpkgs.nixlore.dev>
In-Reply-To: <428007@nixpkgs.nixlore.dev>
References: <428007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428007/commits/5d8732a714b12fb39d66fbbb4e377f45cffa6e0f
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5fa7b0683dee398baa3740c324be2d74410853d8)
---
 pkgs/by-name/go/goimapnotify/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/goimapnotify/package.nix b/pkgs/by-name/go/goimapnotify/package.nix
index 44ab2078d583..095f12b05b93 100644
--- a/pkgs/by-name/go/goimapnotify/package.nix
+++ b/pkgs/by-name/go/goimapnotify/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "goimapnotify";
-  version = "2.4";
+  version = "2.5.3";
 
   src = fetchFromGitLab {
     owner = "shackra";
     repo = "goimapnotify";
-    rev = version;
-    hash = "sha256-ieaj97CjoSc/qt/JebATHmiJ7RIvNUpFZjEM6mqG9Rk=";
+    tag = version;
+    hash = "sha256-sA2fXk7/xnPl8ogrF00fiRCZvhFoHWjNlugL6gTGHk0=";
   };
 
-  vendorHash = "sha256-rWPXQj0XFS/Mv9ylGv09vol0kkRDNaOAEgnJvSWMvoI=";
+  vendorHash = "sha256-5cZzaCoOR1R7iST0q3GaJbYIbKKEigeWqhp87maOL04=";
 
   postPatch = ''
     for f in command.go command_test.go; do
