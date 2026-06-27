From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tdarr: Add missing openssl support for rust backend
Date: Sat, 27 Jun 2026 08:04:50 +0000
Message-ID: <535934.patch.a0fbb17ad56c@nixpkgs.nixlore.dev>
In-Reply-To: <535934@nixpkgs.nixlore.dev>
References: <535934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535934/commits/a0fbb17ad56c2c30ff8da1b10ea649c914c158ee
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tdarr/common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/tdarr/common.nix b/pkgs/tools/misc/tdarr/common.nix
index 27a826c61769..06057ded501e 100644
--- a/pkgs/tools/misc/tdarr/common.nix
+++ b/pkgs/tools/misc/tdarr/common.nix
@@ -24,6 +24,7 @@
   tesseract4,
   perl,
   apprise,
+  openssl,
 }:
 {
   pname,
@@ -129,6 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxfixes
     apprise
+    openssl
   ];
 
   postPatch = ''
