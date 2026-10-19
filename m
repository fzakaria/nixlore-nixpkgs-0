From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] boxfort: 0.1.8 -> 0.1.9
Date: Mon, 19 Oct 2026 12:36:29 +0000
Message-ID: <575983.patch.418c32a0f34c@nixpkgs.nixlore.dev>
In-Reply-To: <575983@nixpkgs.nixlore.dev>
References: <575983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575983/commits/418c32a0f34c3dcb05f7b58c783be9f7a7781cdc
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boxfort/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/bo/boxfort/package.nix b/pkgs/by-name/bo/boxfort/package.nix
index 71cb4b13e742..062cf4266cee 100644
--- a/pkgs/by-name/bo/boxfort/package.nix
+++ b/pkgs/by-name/bo/boxfort/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "boxfort";
-  version = "0.1.8";
+  version = "0.1.9";
 
   __structuredAttrs = true;
   __strictDeps = true;
@@ -21,15 +21,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Snaipe";
     repo = "BoxFort";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-A79IDBDo/pX03aEaXZbmNW+0k/TTtpT1e6HZsLz8I+E=";
+    hash = "sha256-czuMuB6Un/r+ubcaLg1uioyOGGsN6ooKs8Y44shkks4=";
   };
 
-  postPatch = ''
-    # provide the correct version to the pc file
-    substituteInPlace meson.build \
-      --replace-fail "'0.0.1'," "'${finalAttrs.version}',"
-  '';
-
   nativeBuildInputs = [
     meson
     ninja
