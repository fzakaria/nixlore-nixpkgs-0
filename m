From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zrc: 2.7 -> 2.8
Date: Fri, 04 Sep 2026 12:52:33 +0000
Message-ID: <559878.patch.9ace62b45a4d@nixpkgs.nixlore.dev>
In-Reply-To: <559878@nixpkgs.nixlore.dev>
References: <559878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559878/commits/9ace62b45a4da9ace982186367928d520acb6de8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zr/zrc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zr/zrc/package.nix b/pkgs/by-name/zr/zrc/package.nix
index 6c1aa9f6d4fa..4dc01d94f5c8 100644
--- a/pkgs/by-name/zr/zrc/package.nix
+++ b/pkgs/by-name/zr/zrc/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zrc";
-  version = "2.7";
+  version = "2.8";
 
   src = fetchFromGitHub {
     owner = "Edd12321";
     repo = "zrc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zhSrLzC4dCfx6Y7xc/yZHj+8EQd0senY7TWJ6S3Atf8=";
+    hash = "sha256-lZLH1k6kYnAjuxmwwgFWW4FyuoG8fTY5FxtS5DX1Evw=";
   };
 
   nativeBuildInputs = [
