From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] halo: 2.27.2 -> 2.27.3
Date: Thu, 19 Nov 2026 04:41:29 +0000
Message-ID: <590220.patch.585b577c703e@nixpkgs.nixlore.dev>
In-Reply-To: <590220@nixpkgs.nixlore.dev>
References: <590220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590220/commits/585b577c703e00b6a9f05fc450b9e21a9d3e402a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/halo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/halo/package.nix b/pkgs/by-name/ha/halo/package.nix
index 517a928709d5..3a493f1fd5a3 100644
--- a/pkgs/by-name/ha/halo/package.nix
+++ b/pkgs/by-name/ha/halo/package.nix
@@ -8,10 +8,10 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "halo";
-  version = "2.27.2";
+  version = "2.27.3";
   src = fetchurl {
     url = "https://github.com/halo-dev/halo/releases/download/v${finalAttrs.version}/halo-${finalAttrs.version}.jar";
-    hash = "sha256-qoby6ZsEML16g9quJK0zdg9xYhVMFHtv84fph4c0jRQ=";
+    hash = "sha256-guqBzdEFN3DIkypdybHsksddgHitz+Quw3C/yYSGpRo=";
   };
 
   nativeBuildInputs = [
