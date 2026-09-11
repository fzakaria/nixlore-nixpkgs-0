From: "Shringe" <git@nsaria.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] siglo: fix dependencies for version 0.9.9
Date: Fri, 11 Sep 2026 18:59:15 +0000
Message-ID: <562368.patch.e21f9c7b31b9@nixpkgs.nixlore.dev>
In-Reply-To: <562368@nixpkgs.nixlore.dev>
References: <562368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562368/commits/e21f9c7b31b9b6df0e002cdddaab1a7dcb585714
X-GitHub-Login: Shringe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/siglo/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/si/siglo/package.nix b/pkgs/by-name/si/siglo/package.nix
index 51ecd6aa55a7..e94717d0ab2b 100644
--- a/pkgs/by-name/si/siglo/package.nix
+++ b/pkgs/by-name/si/siglo/package.nix
@@ -53,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     gatt
     pybluez
     requests
+    distutils
   ];
 
   preFixup = ''
