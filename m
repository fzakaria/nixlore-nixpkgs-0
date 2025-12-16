From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvmi: 0.14.0-unstable-2025-04-09 -> 0.14.0-unstable-2025-12-14
Date: Tue, 16 Dec 2025 09:08:58 +0000
Message-ID: <471296.patch.8d841fe373a4@nixpkgs.nixlore.dev>
In-Reply-To: <471296@nixpkgs.nixlore.dev>
References: <471296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471296/commits/8d841fe373a4ebbea88d3d9281222042dcab2f9b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvmi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libvmi/package.nix b/pkgs/by-name/li/libvmi/package.nix
index d8e240b5db67..aec24a470286 100644
--- a/pkgs/by-name/li/libvmi/package.nix
+++ b/pkgs/by-name/li/libvmi/package.nix
@@ -24,14 +24,14 @@
 
 let
   pname = "libvmi";
-  version = "0.14.0-unstable-2025-04-09";
+  version = "0.14.0-unstable-2025-12-14";
   libVersion = "0.0.15";
 
   src = fetchFromGitHub {
     owner = "libvmi";
     repo = "libvmi";
-    rev = "872ccc6efac607b83b603fef691c3641656fed34";
-    hash = "sha256-8rqcDU4y86Uq6I7LOOMhMYWLEt7TxvzHilddUoutMOw=";
+    rev = "b196d72af1c549a494a321a15f725fbd90cd4686";
+    hash = "sha256-JxATmUI/rsWUF/ChavD0lHNNSeblzV5xtG/4BDcJ9T4=";
   };
 in
 
