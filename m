From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monkeys-audio: 13.47 -> 13.50
Date: Mon, 30 Nov 2026 13:19:03 +0000
Message-ID: <595560.patch.5a62882a7f8b@nixpkgs.nixlore.dev>
In-Reply-To: <595560@nixpkgs.nixlore.dev>
References: <595560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595560/commits/5a62882a7f8b7f8ca705a7e260d05b7dd2c7cfc5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monkeys-audio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/monkeys-audio/package.nix b/pkgs/by-name/mo/monkeys-audio/package.nix
index fe5f71f05d78..5b2576e5856f 100644
--- a/pkgs/by-name/mo/monkeys-audio/package.nix
+++ b/pkgs/by-name/mo/monkeys-audio/package.nix
@@ -6,12 +6,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "13.47";
+  version = "13.50";
   pname = "monkeys-audio";
 
   src = fetchzip {
     url = "https://monkeysaudio.com/files/MAC_${builtins.concatStringsSep "" (lib.strings.splitString "." finalAttrs.version)}_SDK.zip";
-    hash = "sha256-XuWhFZWZJwx1+k1NxfegOe5vGBYuzTv6/3rOrq0yv4c=";
+    hash = "sha256-URaGsDbiwRu0JHiG4YuDzNLTDeH5CTJi7wGqjhFn4+s=";
     stripRoot = false;
   };
 
