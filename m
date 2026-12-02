From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opencloud-desktop: 4.0.0 -> 5.0.0
Date: Wed, 02 Dec 2026 15:28:45 +0000
Message-ID: <596671.patch.dc3b8f50c48c@nixpkgs.nixlore.dev>
In-Reply-To: <596671@nixpkgs.nixlore.dev>
References: <596671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596671/commits/dc3b8f50c48cf6c7d2538a679ee425578052a6f8
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/opencloud-eu/desktop/compare/v4.0.0...v5.0.0

Changelog: https://github.com/opencloud-eu/desktop/releases/tag/v5.0.0
---
 pkgs/by-name/op/opencloud-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opencloud-desktop/package.nix b/pkgs/by-name/op/opencloud-desktop/package.nix
index a497a4cfc37e..506f95550418 100644
--- a/pkgs/by-name/op/opencloud-desktop/package.nix
+++ b/pkgs/by-name/op/opencloud-desktop/package.nix
@@ -12,12 +12,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencloud-desktop";
-  version = "4.0.0";
+  version = "5.0.0";
   src = fetchFromGitHub {
     owner = "opencloud-eu";
     repo = "desktop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-f8R/q6oyMpPBW3viWoWZeRVrcHYX46JiNIdvONdaqQQ=";
+    hash = "sha256-BQ+JOIH4FcwRBbaLRD8Ka4nCs0g5nlIB5LNJ/6TU06k=";
   };
 
   buildInputs = [
