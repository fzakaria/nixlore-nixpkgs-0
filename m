From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iina: 1.4.2 -> 1.4.4
Date: Thu, 02 Jul 2026 12:43:02 +0000
Message-ID: <537789.patch.caec0d1b52d8@nixpkgs.nixlore.dev>
In-Reply-To: <537789@nixpkgs.nixlore.dev>
References: <537789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537789/commits/caec0d1b52d807d6080eed68e56ab2094504d666
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/iina/iina/releases/tag/v1.4.4
Diff: https://github.com/iina/iina/compare/v1.4.2...v1.4.4
---
 pkgs/by-name/ii/iina/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ii/iina/package.nix b/pkgs/by-name/ii/iina/package.nix
index 6b81eb4628a0..f9f505b81a12 100644
--- a/pkgs/by-name/ii/iina/package.nix
+++ b/pkgs/by-name/ii/iina/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "iina";
-  version = "1.4.2";
+  version = "1.4.4";
 
   src = fetchurl {
     url = "https://github.com/iina/iina/releases/download/v${finalAttrs.version}/IINA.v${finalAttrs.version}.dmg";
-    hash = "sha256-Lg/Yn7uhySpsEVFx5bUZBIg7tJf75ROmlh0ID7qwj/Y=";
+    hash = "sha256-3Q/AvUs3+1ehyNMNbjIBs6ZLr9KZWf5WlTlkYTI3vrE=";
   };
 
   nativeBuildInputs = [ undmg ];
