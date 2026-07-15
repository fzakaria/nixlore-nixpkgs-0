From: "alfarel" <alfarelcynthesis@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tauon: 10.0.1 -> 11.1.1
Date: Wed, 15 Jul 2026 15:54:26 +0000
Message-ID: <542277.patch.7ea6391400a5@nixpkgs.nixlore.dev>
In-Reply-To: <542277@nixpkgs.nixlore.dev>
References: <542277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542277/commits/7ea6391400a588fc07e54db1c5951a3f11c3c998
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tauon/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
index bf5a77b7299a..39975a05faba 100644
--- a/pkgs/by-name/ta/tauon/package.nix
+++ b/pkgs/by-name/ta/tauon/package.nix
@@ -28,12 +28,12 @@
   withDiscordRPC ? true,
 }:
 let
-  version = "10.0.1";
+  version = "11.1.1";
   src = fetchFromGitHub {
     owner = "Taiko2k";
     repo = "Tauon";
     tag = "v${version}";
-    hash = "sha256-atLyNePy3pc3xJFliy5hITC5R0VU6jfHYqfq8RxqGoM=";
+    hash = "sha256-/E8+c8FX8JnSaYgaXRKE2u6eIWjkL4yGU1WQTluGWjY=";
   };
 
   lrclib-solver = rustPlatform.buildRustPackage {
@@ -126,6 +126,7 @@ python3Packages.buildPythonApplication {
       pygobject3
       pyopengl
       pysdl3
+      rapidfuzz
       requests
       send2trash
       setproctitle
