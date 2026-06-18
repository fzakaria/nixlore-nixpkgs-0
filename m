From: "Josef Hofer" <me@jhofer.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mist-cli: 2.2 -> 2.3
Date: Thu, 18 Jun 2026 09:58:21 +0000
Message-ID: <532942.patch.39d213b95668@nixpkgs.nixlore.dev>
In-Reply-To: <532942@nixpkgs.nixlore.dev>
References: <532942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532942/commits/39d213b95668b88b1326f4c4c256ee6aae517f2f
X-GitHub-Login: ojsef39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ninxsoft/mist-cli/compare/v2.2...v2.3
---
 pkgs/by-name/mi/mist-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mist-cli/package.nix b/pkgs/by-name/mi/mist-cli/package.nix
index 48b5bf6d5584..a071fe60c927 100644
--- a/pkgs/by-name/mi/mist-cli/package.nix
+++ b/pkgs/by-name/mi/mist-cli/package.nix
@@ -9,11 +9,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "mist-cli";
-  version = "2.2";
+  version = "2.3";
 
   src = fetchurl {
     url = "https://github.com/ninxsoft/mist-cli/releases/download/v${finalAttrs.version}/mist-cli.${finalAttrs.version}.pkg";
-    hash = "sha256-d+tm37X6JC5r23D8WTsxIkL0RU4U58pJmLermwjOgCE=";
+    hash = "sha256-rUIA40JTXndE7W2wQiayhAP9RPTQMeJV8d6NUy/Immk=";
   };
 
   __structuredAttrs = true;
