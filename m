From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termius: add missing sqlite dependency
Date: Wed, 01 Oct 2025 12:20:34 +0000
Message-ID: <447716.patch.bf9c79214aba@nixpkgs.nixlore.dev>
In-Reply-To: <447716@nixpkgs.nixlore.dev>
References: <447716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447716/commits/bf9c79214aba710ac6b4cbee5621ee918d08404b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termius/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/te/termius/package.nix b/pkgs/by-name/te/termius/package.nix
index 66c858c97602..f7138fcfdcda 100644
--- a/pkgs/by-name/te/termius/package.nix
+++ b/pkgs/by-name/te/termius/package.nix
@@ -9,6 +9,7 @@
   lib,
   libsecret,
   libgbm,
+  sqlite,
   udev,
   wrapGAppsHook3,
   writeScript,
@@ -57,6 +58,7 @@ stdenv.mkDerivation rec {
     alsa-lib
     libsecret
     libgbm
+    sqlite
   ];
 
   unpackPhase = ''
