From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fuse-emulator: 1.9.0 -> 1.9.1
Date: Thu, 20 Aug 2026 10:38:00 +0000
Message-ID: <554655.patch.3130ffcbaffe@nixpkgs.nixlore.dev>
In-Reply-To: <554655@nixpkgs.nixlore.dev>
References: <554655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554655/commits/3130ffcbaffe12783c4d918322e1f89805cb1754
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/fuse-emulator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fu/fuse-emulator/package.nix b/pkgs/by-name/fu/fuse-emulator/package.nix
index 3f0bd507cc4b..34cc9dcc6ee6 100644
--- a/pkgs/by-name/fu/fuse-emulator/package.nix
+++ b/pkgs/by-name/fu/fuse-emulator/package.nix
@@ -18,11 +18,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fuse-emulator";
-  version = "1.9.0";
+  version = "1.9.1";
 
   src = fetchurl {
     url = "mirror://sourceforge/fuse-emulator/fuse-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-NGGMQZ4hXhauRYTyJ+iZ5OVb4d25D7AzgMkQrBbKs4o=";
+    hash = "sha256-WBW0IlbU3ShYHVnzzuwz/Nc2t6aK/gMrHmW6cU+1VkI=";
   };
 
   nativeBuildInputs = [
