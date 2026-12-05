From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _3cpio: 0.14.0 -> 0.14.1
Date: Sat, 05 Dec 2026 07:26:57 +0000
Message-ID: <597829.patch.0bc4b1532e82@nixpkgs.nixlore.dev>
In-Reply-To: <597829@nixpkgs.nixlore.dev>
References: <597829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597829/commits/0bc4b1532e82854ff38d098f7b9aa70680002b98
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_3/_3cpio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/_3/_3cpio/package.nix b/pkgs/by-name/_3/_3cpio/package.nix
index 9d86c906a138..c0e49cdcc254 100644
--- a/pkgs/by-name/_3/_3cpio/package.nix
+++ b/pkgs/by-name/_3/_3cpio/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "3cpio";
-  version = "0.14.0";
+  version = "0.14.1";
 
   src = fetchFromGitHub {
     owner = "bdrung";
     repo = "3cpio";
     tag = finalAttrs.version;
-    hash = "sha256-BKJ1DIKRcOviWyz6cituxSynzZSvVvR1muesL91cIAg=";
+    hash = "sha256-s54LW5ZqmPFXw6obI2GrmtjQzAiPd/QFS1pu4Z3o6uI=";
   };
 
-  cargoHash = "sha256-q3WcEv2JF6SHdeFPSJrx0aE/DU/v08ihZjklJRVLwPY=";
+  cargoHash = "sha256-ZkIwW+YrsOOqqBhhJPcIyxSQQMzZiWXTMa2Spfi6IuU=";
 
   # Tests attempt to access arbitrary filepaths
   doCheck = false;
