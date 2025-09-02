From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chunkfs: add yayayayaka to maintainers
Date: Tue, 02 Sep 2025 16:57:51 +0000
Message-ID: <439637.patch.b0d16ddd0986@nixpkgs.nixlore.dev>
In-Reply-To: <439637@nixpkgs.nixlore.dev>
References: <439637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439637/commits/b0d16ddd09865f26d4f94ca9cc14f23b6ed02615
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 05ca0642647b87001a5f4cc9a46e1458470b0f49)
---
 pkgs/by-name/ch/chunkfs/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ch/chunkfs/package.nix b/pkgs/by-name/ch/chunkfs/package.nix
index 5b7dd92b1745..1709df4f5fb9 100644
--- a/pkgs/by-name/ch/chunkfs/package.nix
+++ b/pkgs/by-name/ch/chunkfs/package.nix
@@ -35,5 +35,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://chunkfs.florz.de";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ yayayayaka ];
   };
 })
