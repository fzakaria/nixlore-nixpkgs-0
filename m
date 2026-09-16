From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] brlcad: use tinygltf_2 to fix build
Date: Wed, 16 Sep 2026 23:00:30 +0000
Message-ID: <564045.patch.88af8524e534@nixpkgs.nixlore.dev>
In-Reply-To: <564045@nixpkgs.nixlore.dev>
References: <564045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564045/commits/88af8524e5343242429acec80d58bb2167e3ae19
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brlcad/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/br/brlcad/package.nix b/pkgs/by-name/br/brlcad/package.nix
index dbdaee6b2afb..778c2a736045 100644
--- a/pkgs/by-name/br/brlcad/package.nix
+++ b/pkgs/by-name/br/brlcad/package.nix
@@ -29,7 +29,7 @@
   qt6,
   stepcode,
   tcl,
-  tinygltf,
+  tinygltf_2,
   tk,
   zlib,
 
@@ -224,7 +224,7 @@ stdenv.mkDerivation (finalAttrs: {
     pugixml
     stepcode
     tcl
-    tinygltf
+    tinygltf_2
     tk
     zlib
   ]
