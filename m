From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_091/100]_rundeck-cli:_makeWrapper_=E2=86=92_makeBinaryWr?= =?utf-8?q?apper?=
Date: Thu, 28 Aug 2025 05:04:31 +0000
Message-ID: <437784.patch.c7d481eed937@nixpkgs.nixlore.dev>
In-Reply-To: <437784@nixpkgs.nixlore.dev>
References: <437784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437784/commits/c7d481eed93762fae20fb6805635187b0b99c494
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(partially cherry picked from commit 7c0d6e3759bdbcd7bc6c1370604b28a8497d5960)
---
 pkgs/by-name/ru/rundeck-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/rundeck-cli/package.nix b/pkgs/by-name/ru/rundeck-cli/package.nix
index cbef2684ae51..77b5ef6deb5d 100644
--- a/pkgs/by-name/ru/rundeck-cli/package.nix
+++ b/pkgs/by-name/ru/rundeck-cli/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  makeWrapper,
+  makeBinaryWrapper,
   jre11_minimal,
   jdk11_headless,
   versionCheckHook,
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-c6QAgwyRCtoOlS7DEmjyK3BwHV122bilL6H+Hzrv2dQ=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ makeBinaryWrapper ];
   buildInputs = [ jre11_minimal_headless ];
 
   dontUnpack = true;
