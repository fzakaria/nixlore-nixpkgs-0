From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bsp-layout: fix version scheme
Date: Thu, 16 Jul 2026 00:26:30 +0000
Message-ID: <542417.patch.3a7c15792f2f@nixpkgs.nixlore.dev>
In-Reply-To: <542417@nixpkgs.nixlore.dev>
References: <542417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542417/commits/3a7c15792f2f903ebcc8e7defb15ce12678b8bf5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bs/bsp-layout/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bs/bsp-layout/package.nix b/pkgs/by-name/bs/bsp-layout/package.nix
index b2bd5722abc2..a273fe92234b 100644
--- a/pkgs/by-name/bs/bsp-layout/package.nix
+++ b/pkgs/by-name/bs/bsp-layout/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation {
   pname = "bsp-layout";
-  version = "unstable-2022-06-19";
+  version = "0.0.10-unstable-2022-06-19";
 
   src = fetchFromGitHub {
     owner = "phenax";
