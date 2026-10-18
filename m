From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libunistring: 1.4.2 -> 1.5
Date: Sun, 18 Oct 2026 12:37:45 +0000
Message-ID: <575595.patch.6c535b8e06d8@nixpkgs.nixlore.dev>
In-Reply-To: <575595@nixpkgs.nixlore.dev>
References: <575595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575595/commits/6c535b8e06d8b91b379d7e8bd455c1884fd4e675
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libunistring/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libunistring/default.nix b/pkgs/development/libraries/libunistring/default.nix
index 74a0d3957347..fcb594f435a0 100644
--- a/pkgs/development/libraries/libunistring/default.nix
+++ b/pkgs/development/libraries/libunistring/default.nix
@@ -21,13 +21,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libunistring";
-  version = "1.4.2";
+  version = "1.5";
 
   __structuredAttrs = true;
 
   src = fetchurl {
     url = "mirror://gnu/libunistring/libunistring-${finalAttrs.version}.tar.gz";
-    hash = "sha256-6CZksXAGTmIzGWISayWdRS1Tsie7SpOrIAQNhG/sAdg=";
+    hash = "sha256-Ww7NRsvyJTdfIKtAVhl+ZqesWQ4mhMBpr0B64zg8nYE=";
   };
 
   outputs = [
