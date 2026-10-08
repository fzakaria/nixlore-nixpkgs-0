From: "Giacomo Di Clerico" <giacomodiclerico@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dms-shell: 1.6.2 -> 1.6.3
Date: Thu, 08 Oct 2026 14:03:57 +0000
Message-ID: <571738.patch.abd4db9f24d2@nixpkgs.nixlore.dev>
In-Reply-To: <571738@nixpkgs.nixlore.dev>
References: <571738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571738/commits/abd4db9f24d278e21d5a5b99307b09323cf0fe9e
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AvengeMedia/DankMaterialShell/compare/v1.6.2...v1.6.3

Changelog: https://github.com/AvengeMedia/DankMaterialShell/releases/tag/v1.6.3
---
 pkgs/by-name/dm/dms-shell/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dm/dms-shell/package.nix b/pkgs/by-name/dm/dms-shell/package.nix
index d4bff7f74903..91e268881f79 100644
--- a/pkgs/by-name/dm/dms-shell/package.nix
+++ b/pkgs/by-name/dm/dms-shell/package.nix
@@ -29,14 +29,14 @@ buildGoModule (
   in
   {
     pname = "dms-shell";
-    version = "1.6.2";
+    version = "1.6.3";
 
     src = fetchFromGitHub {
       owner = "AvengeMedia";
       repo = "DankMaterialShell";
       tag = "v${finalAttrs.version}";
       fetchSubmodules = true;
-      hash = "sha256-U1D/RVtIULXwywT5BgOrhW5qge4AdBfTLSXxCSLn4F0=";
+      hash = "sha256-WRgr/uTGEQ6YWwFxOHqHU9+5s2ktAyfzrVd2gdTuShs=";
     };
 
     sourceRoot = "${finalAttrs.src.name}/core";
