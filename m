From: =?utf-8?q?Thomas_M=C3=BChlbacher?= <tmuehlbacher@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fwupd: 2.0.18 -> 2.0.19
Date: Fri, 19 Dec 2025 12:55:18 +0000
Message-ID: <472372.patch.43816f5cd4d4@nixpkgs.nixlore.dev>
In-Reply-To: <472372@nixpkgs.nixlore.dev>
References: <472372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472372/commits/43816f5cd4d4933f312f864ec0ccb3ce8d8875c7
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fwupd/fwupd/compare/2.0.18...2.0.19

Changelog: https://github.com/fwupd/fwupd/releases/tag/2.0.19
---
 pkgs/by-name/fw/fwupd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fw/fwupd/package.nix b/pkgs/by-name/fw/fwupd/package.nix
index 5cfaac86114e..cbdf4702a393 100644
--- a/pkgs/by-name/fw/fwupd/package.nix
+++ b/pkgs/by-name/fw/fwupd/package.nix
@@ -135,7 +135,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fwupd";
-  version = "2.0.18";
+  version = "2.0.19";
 
   # libfwupd goes to lib
   # daemon, plug-ins and libfwupdplugin go to out
@@ -153,7 +153,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "fwupd";
     repo = "fwupd";
     tag = finalAttrs.version;
-    hash = "sha256-hF0fSn8lh0E0UQ+7HgMvqjltFajjx11s7THZYpt/hlE=";
+    hash = "sha256-DjO+7CEOef5KMbYEPtDr3GrnXTDUO/jwwZ4P17o4oDg=";
   };
 
   patches = [
