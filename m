From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] shutter: 0.99.6 -> 0.99.7
Date: Sun, 10 May 2026 18:28:42 +0000
Message-ID: <518790.patch.91d60064ffbf@nixpkgs.nixlore.dev>
In-Reply-To: <518790@nixpkgs.nixlore.dev>
References: <518790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518790/commits/91d60064ffbfb8f925fdbed414d178c9670dc66e
X-GitHub-Login: Ansh-Sonkusare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/shutter-project/shutter/compare/v0.99.6...0.99.7
Changelog: https://github.com/shutter-project/shutter/releases/tag/0.99.7
---
 pkgs/by-name/sh/shutter/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shutter/package.nix b/pkgs/by-name/sh/shutter/package.nix
index 8a8efe811e9e..78135dd6fddc 100644
--- a/pkgs/by-name/sh/shutter/package.nix
+++ b/pkgs/by-name/sh/shutter/package.nix
@@ -64,13 +64,15 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "shutter";
-  version = "0.99.6";
+  version = "0.99.7";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "shutter-project";
     repo = "shutter";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-2wRPmTpFfgU8xW9Fyn1+TMowcKm3pukT1ck06IWPiGo=";
+    tag = finalAttrs.version;
+    sha256 = "sha256-iri4yj2DujsEfpa6u4f5bpaOhWL0h/XbSlolkSJgKgE=";
   };
 
   nativeBuildInputs = [ wrapGAppsHook3 ];
