From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qui: 1.9.0 -> 1.9.1
Date: Wed, 10 Dec 2025 13:02:40 +0000
Message-ID: <469585.patch.195d8651f7d0@nixpkgs.nixlore.dev>
In-Reply-To: <469585@nixpkgs.nixlore.dev>
References: <469585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469585/commits/195d8651f7d00510e6b9ac2881182619417b2ab7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/autobrr/qui/compare/v1.9.0...v1.9.1

Changelog: https://github.com/autobrr/qui/releases/tag/v1.9.1
(cherry picked from commit 45c8b55ff9018110d17bf3a47a0f69ec429be067)
---
 pkgs/by-name/qu/qui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index 24b25d21440e..90fe6b5fa63f 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -11,12 +11,12 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "qui";
-  version = "1.9.0";
+  version = "1.9.1";
   src = fetchFromGitHub {
     owner = "autobrr";
     repo = "qui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-M2ufnazZ2/1RLDbsFWs5pikw5Os+flMS6swAjDmGoFE=";
+    hash = "sha256-PcJl9nxHPWv17AqtEok0qHhrTQ1WInUKAtxrxoSeMSw=";
   };
 
   qui-web = stdenvNoCC.mkDerivation (finalAttrs': {
