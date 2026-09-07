From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] crosswords: 0.3.17 -> 0.3.18.1
Date: Mon, 07 Sep 2026 12:47:28 +0000
Message-ID: <560880.patch.931060e7dde5@nixpkgs.nixlore.dev>
In-Reply-To: <560880@nixpkgs.nixlore.dev>
References: <560880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560880/commits/931060e7dde504665136265471f285597bc1bcea
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://gitlab.gnome.org/jrb/crosswords/-/blob/0.3.18.1/NEWS.md

diff: https://gitlab.gnome.org/jrb/crosswords/-/compare/0.3.17...0.3.18.1
---
 pkgs/by-name/cr/crosswords/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/crosswords/package.nix b/pkgs/by-name/cr/crosswords/package.nix
index 42524c470287..4e6e0b6fddda 100644
--- a/pkgs/by-name/cr/crosswords/package.nix
+++ b/pkgs/by-name/cr/crosswords/package.nix
@@ -18,14 +18,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "crosswords";
-  version = "0.3.17";
+  version = "0.3.18.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "jrb";
     repo = "crosswords";
     rev = finalAttrs.version;
-    hash = "sha256-VeiVuMEfMCVjSk52BGtlypapeW6CBW1VQsrtDS8aCoY=";
+    hash = "sha256-d8KwZ06WubqIRq5aPm+W/MfLgNcLP+233gur5pLF/PY=";
   };
 
   nativeBuildInputs = [
