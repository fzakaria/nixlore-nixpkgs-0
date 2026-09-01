From: "Gregory Presser" <gpress2222@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] weylus: pin typescript to typescript_5
Date: Tue, 01 Sep 2026 19:10:27 +0000
Message-ID: <558890.patch.de189a2b5732@nixpkgs.nixlore.dev>
In-Reply-To: <558890@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890/commits/de189a2b5732d9a5fc00bc87b3859d353c852d84
X-GitHub-Login: GIP2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weylus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/weylus/package.nix b/pkgs/by-name/we/weylus/package.nix
index f0b0022dbf0b..da377e8620b1 100644
--- a/pkgs/by-name/we/weylus/package.nix
+++ b/pkgs/by-name/we/weylus/package.nix
@@ -28,7 +28,7 @@
   git,
   autoconf,
   libtool,
-  typescript,
+  typescript_5,
   wayland,
   libxkbcommon,
 }:
@@ -72,7 +72,7 @@ rustPlatform.buildRustPackage {
   nativeBuildInputs = [
     cmake
     git
-    typescript
+    typescript_5
     makeWrapper
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
