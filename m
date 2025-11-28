From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rebels-in-the-sky: 1.1.3 -> 1.3.0
Date: Fri, 28 Nov 2025 21:26:51 +0000
Message-ID: <466068.patch.1e6ac954e5b8@nixpkgs.nixlore.dev>
In-Reply-To: <466068@nixpkgs.nixlore.dev>
References: <466068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466068/commits/1e6ac954e5b8cf393ec22860fab232ec9acd50b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rebels-in-the-sky/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/rebels-in-the-sky/package.nix b/pkgs/by-name/re/rebels-in-the-sky/package.nix
index e3e692092682..d8ee8db57480 100644
--- a/pkgs/by-name/re/rebels-in-the-sky/package.nix
+++ b/pkgs/by-name/re/rebels-in-the-sky/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rebels-in-the-sky";
-  version = "1.1.3";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "ricott1";
     repo = "rebels-in-the-sky";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-F7UsJ5EJDuDlre/UBUcHR3zNk3cvlpPsOYPsAy/n8MI=";
+    hash = "sha256-+NkwvadtTuNdGRzv/yg6kJ4ctc1m5vTwkQhPvjCuIO0=";
   };
 
-  cargoHash = "sha256-+OavpkMn2bQMLK7J3dzW0MnxVKdmpPoibpQG4cC4EvQ=";
+  cargoHash = "sha256-lLfUT36oCvsT/q7Hf8aemLwIHicaNKhcrvWURXhiScg=";
 
   patches = lib.optionals (!withRadio) [
     ./disable-radio.patch
