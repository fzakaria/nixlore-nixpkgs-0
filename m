From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] sequoia-wot: 0.12.0 -> 0.15.0-unstable-2026-02-25
Date: Thu, 26 Mar 2026 03:02:55 +0000
Message-ID: <503577.patch.20c17b862a74@nixpkgs.nixlore.dev>
In-Reply-To: <503577@nixpkgs.nixlore.dev>
References: <503577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503577/commits/20c17b862a7432fe4c3c1a8ebdf0c7fc1104cb1d
X-GitHub-Login: xBLACKICEx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://gitlab.com/sequoia-pgp/sequoia-wot/-/compare/v0.12.0...47a8fe9fe42319cae7a1185a2370e2e07f7e2898

Fixes #503053.
---
 pkgs/by-name/se/sequoia-wot/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-wot/package.nix b/pkgs/by-name/se/sequoia-wot/package.nix
index 0b4d02fdcddf..a93d6d031ad5 100644
--- a/pkgs/by-name/se/sequoia-wot/package.nix
+++ b/pkgs/by-name/se/sequoia-wot/package.nix
@@ -12,16 +12,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sequoia-wot";
-  version = "0.12.0";
+  version = "0.15.0-unstable-2026-02-25";
 
   src = fetchFromGitLab {
     owner = "sequoia-pgp";
     repo = "sequoia-wot";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-Xbj1XLZQxyEYf/+R5e6EJMmL0C5ohfwZMZPVK5PwmUU=";
+    rev = "47a8fe9fe42319cae7a1185a2370e2e07f7e2898";
+    hash = "sha256-yL5Rod35M+wWfK3Ido+EPtyRKsOqEYmUW7v17oF6iZs=";
   };
 
-  cargoHash = "sha256-hpI791Bz0MqZgjI2E/KMseqfPQU56Qr0xmHigyPv4HU=";
+  cargoHash = "sha256-ykQbFoMH9+HILSlqhPuuW0xaNnUpXiSbhzQfNo66IKc=";
 
   nativeBuildInputs = [
     pkg-config
