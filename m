From: "LuckShiba" <luckshiba@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dms-shell: 1.4.4.1 -> 1.4.5
Date: Sun, 26 Apr 2026 01:02:02 +0000
Message-ID: <513542.patch.d586b0d0d76f@nixpkgs.nixlore.dev>
In-Reply-To: <513542@nixpkgs.nixlore.dev>
References: <513542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513542/commits/d586b0d0d76f7c42880f7007b55503c4e0c5daf9
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dms-shell/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dm/dms-shell/package.nix b/pkgs/by-name/dm/dms-shell/package.nix
index a5bfd58b2c37..0c3f7be424e6 100644
--- a/pkgs/by-name/dm/dms-shell/package.nix
+++ b/pkgs/by-name/dm/dms-shell/package.nix
@@ -28,13 +28,13 @@ buildGoModule (
   in
   {
     pname = "dms-shell";
-    version = "1.4.4.1";
+    version = "1.4.5";
 
     src = fetchFromGitHub {
       owner = "AvengeMedia";
       repo = "DankMaterialShell";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-iYBdSBvcW7bJtc84G6k5TFJEbPHQrif9KzZyE9Lbq8M=";
+      hash = "sha256-K/DtFratLxaZ4+YS9G+HZA37banWacXYznmul3XPKKM=";
     };
 
     sourceRoot = "${finalAttrs.src.name}/core";
