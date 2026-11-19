From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monkeys-audio: 13.45 -> 13.47
Date: Thu, 19 Nov 2026 06:57:31 +0000
Message-ID: <590255.patch.8d4543731fda@nixpkgs.nixlore.dev>
In-Reply-To: <590255@nixpkgs.nixlore.dev>
References: <590255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590255/commits/8d4543731fda3b0416d6aadad170a6eb390a0055
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monkeys-audio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/monkeys-audio/package.nix b/pkgs/by-name/mo/monkeys-audio/package.nix
index 8cb371e0eb34..fe5f71f05d78 100644
--- a/pkgs/by-name/mo/monkeys-audio/package.nix
+++ b/pkgs/by-name/mo/monkeys-audio/package.nix
@@ -6,12 +6,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "13.45";
+  version = "13.47";
   pname = "monkeys-audio";
 
   src = fetchzip {
     url = "https://monkeysaudio.com/files/MAC_${builtins.concatStringsSep "" (lib.strings.splitString "." finalAttrs.version)}_SDK.zip";
-    hash = "sha256-NJeXmI2GqEaMXhGm7cIWP5q+2JipgL/NSXZ+7Fh1IOQ=";
+    hash = "sha256-XuWhFZWZJwx1+k1NxfegOe5vGBYuzTv6/3rOrq0yv4c=";
     stripRoot = false;
   };
 
