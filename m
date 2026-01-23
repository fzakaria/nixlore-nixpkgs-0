From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] f2fs-tools: split man, dev & lib outputs
Date: Fri, 23 Jan 2026 10:14:02 +0000
Message-ID: <483002.patch.d6875a45df74@nixpkgs.nixlore.dev>
In-Reply-To: <483002@nixpkgs.nixlore.dev>
References: <483002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483002/commits/d6875a45df748d051ab85c5955add6e2d8c9ae73
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/f2/f2fs-tools/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/f2/f2fs-tools/package.nix b/pkgs/by-name/f2/f2fs-tools/package.nix
index a50001e3eeb6..3b41245791e8 100644
--- a/pkgs/by-name/f2/f2fs-tools/package.nix
+++ b/pkgs/by-name/f2/f2fs-tools/package.nix
@@ -48,6 +48,13 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  outputs = [
+    "out"
+    "man"
+    "dev"
+    "lib"
+  ];
+
   enableParallelBuilding = true;
 
   meta = {
