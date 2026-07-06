From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cubeb: 0-unstable-2026-06-15 -> 0-unstable-2026-07-03
Date: Mon, 06 Jul 2026 09:11:20 +0000
Message-ID: <538914.patch.12365f443b2d@nixpkgs.nixlore.dev>
In-Reply-To: <538914@nixpkgs.nixlore.dev>
References: <538914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538914/commits/12365f443b2d21a4b4bb7aea4e0f3d5002aa7bc9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cubeb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cu/cubeb/package.nix b/pkgs/by-name/cu/cubeb/package.nix
index 69b1b6dffe26..3daff1cf398c 100644
--- a/pkgs/by-name/cu/cubeb/package.nix
+++ b/pkgs/by-name/cu/cubeb/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cubeb";
-  version = "0-unstable-2026-06-15";
+  version = "0-unstable-2026-07-03";
 
   src = fetchFromGitHub {
     owner = "mozilla";
     repo = "cubeb";
-    rev = "cdb54bbf405e5d75d42d21947cc717b35b0ccbf4";
-    hash = "sha256-PIzIEFTp+F5fC8aGgwjARhvlxktn60BlgGcRb56ZjIk=";
+    rev = "a665efba31740bd477cf2001a5cb289a63e85336";
+    hash = "sha256-X3lgGFJpTHd9c7t3bP+iohHyQ18+YJFghjLnJyPk6wU=";
   };
 
   outputs = [
