From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jftui: 0.7.6 -> 0.7.7
Date: Sun, 22 Nov 2026 00:58:51 +0000
Message-ID: <591541.patch.0b90b9381f53@nixpkgs.nixlore.dev>
In-Reply-To: <591541@nixpkgs.nixlore.dev>
References: <591541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591541/commits/0b90b9381f53dc93830ec6c0c6634526b5a8a2eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jf/jftui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jf/jftui/package.nix b/pkgs/by-name/jf/jftui/package.nix
index b94588a0660b..11121cbbd9f9 100644
--- a/pkgs/by-name/jf/jftui/package.nix
+++ b/pkgs/by-name/jf/jftui/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jftui";
-  version = "0.7.6";
+  version = "0.7.7";
 
   src = fetchFromGitHub {
     owner = "Aanok";
     repo = "jftui";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-0YhLYaPcFgTl5AiE+8Ah8WDMIaxh5Ov3d5Dk3BLLbbs=";
+    sha256 = "sha256-v0PgGu14MkkatLInGLPkRfGaPfrsqb4X2C9vufuugF0=";
   };
 
   nativeBuildInputs = [
