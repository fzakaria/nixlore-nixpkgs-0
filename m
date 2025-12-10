From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qui: 1.9.0 -> 1.9.1
Date: Wed, 10 Dec 2025 12:51:24 +0000
Message-ID: <469583.patch.45c8b55ff901@nixpkgs.nixlore.dev>
In-Reply-To: <469583@nixpkgs.nixlore.dev>
References: <469583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469583/commits/45c8b55ff9018110d17bf3a47a0f69ec429be067
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/autobrr/qui/compare/v1.9.0...v1.9.1

Changelog: https://github.com/autobrr/qui/releases/tag/v1.9.1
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
