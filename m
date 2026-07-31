From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmoto: fix build on darwin
Date: Fri, 31 Jul 2026 11:38:05 +0000
Message-ID: <547722.patch.6b1c1c1f33fc@nixpkgs.nixlore.dev>
In-Reply-To: <547722@nixpkgs.nixlore.dev>
References: <547722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547722/commits/6b1c1c1f33fca134ec4961bdd8408acb05a04c2d
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmoto/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xm/xmoto/package.nix b/pkgs/by-name/xm/xmoto/package.nix
index c09df22d00fa..05f4b59b70e9 100644
--- a/pkgs/by-name/xm/xmoto/package.nix
+++ b/pkgs/by-name/xm/xmoto/package.nix
@@ -40,6 +40,7 @@ stdenv.mkDerivation rec {
     cmake
     gettext
     makeWrapper
+    pkg-config
   ];
 
   buildInputs = [
