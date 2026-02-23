From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyorc: unpin protobuf
Date: Mon, 23 Feb 2026 16:08:30 +0000
Message-ID: <493380.patch.f96261f8abd1@nixpkgs.nixlore.dev>
In-Reply-To: <493380@nixpkgs.nixlore.dev>
References: <493380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493380/commits/f96261f8abd1615f77d3b8400a6df221ff10ad0f
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyorc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyorc/default.nix b/pkgs/development/python-modules/pyorc/default.nix
index efbf3f9cdce9..bd55a275fca2 100644
--- a/pkgs/development/python-modules/pyorc/default.nix
+++ b/pkgs/development/python-modules/pyorc/default.nix
@@ -40,7 +40,7 @@ buildPythonPackage rec {
 
   buildInputs = [
     pkgs.lz4
-    pkgs.protobuf_31
+    pkgs.protobuf
     pkgs.snappy
     pkgs.zlib
     pkgs.zstd
