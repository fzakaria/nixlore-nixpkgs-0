From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyrender: mark broken on darwin
Date: Wed, 27 Aug 2025 00:43:22 +0000
Message-ID: <437348.patch.9aa6d3175a54@nixpkgs.nixlore.dev>
In-Reply-To: <437348@nixpkgs.nixlore.dev>
References: <437348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437348/commits/9aa6d3175a546a9d995bb49d473565a3719a31c0
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyrender/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pyrender/default.nix b/pkgs/development/python-modules/pyrender/default.nix
index d52a0d949ecf..3e6232463a74 100644
--- a/pkgs/development/python-modules/pyrender/default.nix
+++ b/pkgs/development/python-modules/pyrender/default.nix
@@ -98,5 +98,6 @@ buildPythonPackage rec {
     description = "Easy-to-use glTF 2.0-compliant OpenGL renderer for visualization of 3D scenes";
     license = licenses.mit;
     maintainers = with maintainers; [ pbsds ];
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
