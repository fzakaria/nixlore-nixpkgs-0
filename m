From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladybird: 0-unstable-2025-10-16 -> 0-unstable-2025-10-28
Date: Wed, 22 Oct 2025 17:11:51 +0000
Message-ID: <454611.patch.a7aa19e78e4b@nixpkgs.nixlore.dev>
In-Reply-To: <454611@nixpkgs.nixlore.dev>
References: <454611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454611/commits/a7aa19e78e4bd6ec21ba738eb5821fee8b17b86e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/ladybird/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index 10acd1191cfc..65f7df642424 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -34,13 +34,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ladybird";
-  version = "0-unstable-2025-10-16";
+  version = "0-unstable-2025-10-28";
 
   src = fetchFromGitHub {
     owner = "LadybirdBrowser";
     repo = "ladybird";
-    rev = "62c00712faa2cd923f18feb3c72a1348aef51145";
-    hash = "sha256-0sJeSCW5OkhjnQL/vKwi63xOfg63cPFN/jAVrH0Bk/A=";
+    rev = "d2b2d573879a50d8f3d568f9c35b8c660bc43013";
+    hash = "sha256-OOqAYUXjyoZHdXOaPqddeUfYD/SNCNZh6a9ysnEseLA=";
   };
 
   postPatch = ''
