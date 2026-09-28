From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/33] jpsxdec: make use of `lib.licenses.mkLicense`
Date: Mon, 28 Sep 2026 21:05:08 +0000
Message-ID: <568021.patch.3cff7a4d27a9@nixpkgs.nixlore.dev>
In-Reply-To: <568021@nixpkgs.nixlore.dev>
References: <568021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568021/commits/3cff7a4d27a9ba224460e1fc7e3b3278a6ff9fc0
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jp/jpsxdec/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/jp/jpsxdec/package.nix b/pkgs/by-name/jp/jpsxdec/package.nix
index 549d8ddef873..2effc06b72c3 100644
--- a/pkgs/by-name/jp/jpsxdec/package.nix
+++ b/pkgs/by-name/jp/jpsxdec/package.nix
@@ -71,7 +71,8 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/m35/jpsxdec/blob/${finalAttrs.src.rev}/jpsxdec/doc/CHANGES.txt";
     description = "Cross-platform PlayStation 1 audio and video converter";
     homepage = "https://jpsxdec.blogspot.com/";
-    license = {
+    license = lib.licenses.mkLicense {
+      shortName = "jpsxdec";
       url = "https://raw.githubusercontent.com/m35/jpsxdec/${finalAttrs.src.rev}/.github/LICENSE.md";
       free = true;
     };
