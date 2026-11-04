From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] rubberband: remove unneeded makeFlags
Date: Wed, 04 Nov 2026 09:25:29 +0000
Message-ID: <583118.patch.17f4e7410832@nixpkgs.nixlore.dev>
In-Reply-To: <583118@nixpkgs.nixlore.dev>
References: <583118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583118/commits/17f4e7410832322c7c89196c5aa3a324de76d077
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rubberband/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ru/rubberband/package.nix b/pkgs/by-name/ru/rubberband/package.nix
index 7e3b32a8e8b7..31616656a447 100644
--- a/pkgs/by-name/ru/rubberband/package.nix
+++ b/pkgs/by-name/ru/rubberband/package.nix
@@ -57,8 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "tests" finalAttrs.doCheck)
   ];
 
-  makeFlags = [ "AR:=$(AR)" ];
-
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
   meta = {
