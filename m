From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] voms: 2.1.3 -> 2.1.4
Date: Thu, 08 Oct 2026 18:52:33 +0000
Message-ID: <571827.patch.c7046dfc4a41@nixpkgs.nixlore.dev>
In-Reply-To: <571827@nixpkgs.nixlore.dev>
References: <571827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571827/commits/c7046dfc4a41632a49c8a14f5a95f52d0cd423ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/voms/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vo/voms/package.nix b/pkgs/by-name/vo/voms/package.nix
index 44881b68eb0e..fcb87cd0533a 100644
--- a/pkgs/by-name/vo/voms/package.nix
+++ b/pkgs/by-name/vo/voms/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "voms";
-  version = "2.1.3";
+  version = "2.1.4";
 
   src = fetchFromGitHub {
     owner = "italiangrid";
     repo = "voms";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-odwaIGaiJEnxNeysScYknOTimpvvx1vhuHf82VGPoVg=";
+    hash = "sha256-HSxvEwk06OFfyXej7XetcTOCq5bMMHu/sEBnKMMXEZQ=";
   };
 
   passthru = {
