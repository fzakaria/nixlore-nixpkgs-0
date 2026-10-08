From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keka: 1.6.7 -> 1.6.8
Date: Thu, 08 Oct 2026 12:50:18 +0000
Message-ID: <571716.patch.f0822dddf78f@nixpkgs.nixlore.dev>
In-Reply-To: <571716@nixpkgs.nixlore.dev>
References: <571716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571716/commits/f0822dddf78fe5274ad5a256804542a2ced327e8
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/aonez/Keka/releases/tag/v1.6.8
Diff: https://github.com/aonez/Keka/compare/v1.6.7...v1.6.8
---
 pkgs/by-name/ke/keka/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keka/package.nix b/pkgs/by-name/ke/keka/package.nix
index 2dbdb9d454bc..a64229eeaf77 100644
--- a/pkgs/by-name/ke/keka/package.nix
+++ b/pkgs/by-name/ke/keka/package.nix
@@ -6,11 +6,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "keka";
-  version = "1.6.7";
+  version = "1.6.8";
 
   src = fetchzip {
     url = "https://github.com/aonez/Keka/releases/download/v${finalAttrs.version}/Keka-${finalAttrs.version}.zip";
-    hash = "sha256-6zC8lQLkJ/Qppyo3XwK6fy4f/bLsIg0L+4GwFfiVlvg=";
+    hash = "sha256-sVPoH7owX6VvKKqLrEcZww0zWpmY/pV2+LHtg683gds=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
