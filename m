From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] duat: cleanup
Date: Mon, 13 Apr 2026 05:18:14 +0000
Message-ID: <509457.patch.73eb4f12b784@nixpkgs.nixlore.dev>
In-Reply-To: <509457@nixpkgs.nixlore.dev>
References: <509457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509457/commits/73eb4f12b7843469ada3df3952093443f790ee0c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duat/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/du/duat/package.nix b/pkgs/by-name/du/duat/package.nix
index d11f9e768940..0fdd7993ccf7 100644
--- a/pkgs/by-name/du/duat/package.nix
+++ b/pkgs/by-name/du/duat/package.nix
@@ -1,14 +1,14 @@
 {
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
   cargo,
   cc ? targetPackages.stdenv.cc,
+  fetchFromGitHub,
+  lib,
+  makeBinaryWrapper,
+  nix-update-script,
+  rustPlatform,
   rustc,
   targetPackages,
-  makeBinaryWrapper,
   versionCheckHook,
-  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
