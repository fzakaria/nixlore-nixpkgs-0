From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/25] oshu: remove superfluous definition of CMAKE_BUILD_TYPE
Date: Fri, 28 Aug 2026 02:32:28 +0000
Message-ID: <557230.patch.121a4b94c8be@nixpkgs.nixlore.dev>
In-Reply-To: <557230@nixpkgs.nixlore.dev>
References: <557230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557230/commits/121a4b94c8be3aefa2d652e4dbdaeb93e1bfb3bb
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/oshu/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/os/oshu/package.nix b/pkgs/by-name/os/oshu/package.nix
index 0cd6b1d99a36..23446d5ea138 100644
--- a/pkgs/by-name/os/oshu/package.nix
+++ b/pkgs/by-name/os/oshu/package.nix
@@ -42,7 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlag = [
-    "-DCMAKE_BUILD_TYPE=Release"
     "-DOSHU_DEFAULT_SKIN=minimal"
   ];
 
