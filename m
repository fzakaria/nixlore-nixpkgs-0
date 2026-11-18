From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shader-slang: 2026.21 -> 2026.23.1
Date: Wed, 18 Nov 2026 20:07:54 +0000
Message-ID: <590056.patch.a73f2eeb6b95@nixpkgs.nixlore.dev>
In-Reply-To: <590056@nixpkgs.nixlore.dev>
References: <590056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590056/commits/a73f2eeb6b95ed8eb7374f226d6c497de204dbd4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118200754.QKu67gTfLhNfUBmtCPlu6X-LtglhM2n_N-UYJOW5R9Y@z>

---
 pkgs/by-name/sh/shader-slang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shader-slang/package.nix b/pkgs/by-name/sh/shader-slang/package.nix
index c07afb08f182..13e9f0d1c75a 100644
--- a/pkgs/by-name/sh/shader-slang/package.nix
+++ b/pkgs/by-name/sh/shader-slang/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shader-slang";
-  version = "2026.21";
+  version = "2026.23.1";
 
   src = fetchFromGitHub {
     owner = "shader-slang";
     repo = "slang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JSRxVdo7Xp06GmoLtCKN6IwyskCPrgbp4OFoqyt/gEk=";
+    hash = "sha256-9X78S9m9cwuWWu4PHu0Bt4hiQeF+7bwhJNyC7Duo5K0=";
     fetchSubmodules = true;
   };
 
