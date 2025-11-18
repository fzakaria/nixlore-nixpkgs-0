From: "lunik1" <ch.gpg@themaw.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] legends-of-equestria: use megacmd-bin
Date: Tue, 18 Nov 2025 22:32:38 +0000
Message-ID: <463022.patch.f672f715941a@nixpkgs.nixlore.dev>
In-Reply-To: <463022@nixpkgs.nixlore.dev>
References: <463022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463022/commits/f672f715941a13ccddca75f662b27d23d8b63c9c
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/legends-of-equestria/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/legends-of-equestria/package.nix b/pkgs/by-name/le/legends-of-equestria/package.nix
index 4c1b58e89594..a88c61d0d67b 100644
--- a/pkgs/by-name/le/legends-of-equestria/package.nix
+++ b/pkgs/by-name/le/legends-of-equestria/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   runCommand,
-  megacmd,
+  megacmd-bin,
   unzip,
   makeWrapper,
   autoPatchelfHook,
@@ -101,7 +101,7 @@ stdenv.mkDerivation {
           pname = "${pname}-source";
           inherit version;
           nativeBuildInputs = [
-            megacmd
+            megacmd-bin
             unzip
           ];
           outputHashAlgo = "sha256";
