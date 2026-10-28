From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] zenoh-c: 1.10.1 -> 1.10.2
Date: Wed, 28 Oct 2026 23:14:26 +0000
Message-ID: <580286.patch.b5e75c31e8e4@nixpkgs.nixlore.dev>
In-Reply-To: <580286@nixpkgs.nixlore.dev>
References: <580286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580286/commits/b5e75c31e8e43958ddf8e222a551d99b156efbe1
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zenoh-c/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zenoh-c/package.nix b/pkgs/by-name/ze/zenoh-c/package.nix
index bd57f21441c4..fbd528f4251b 100644
--- a/pkgs/by-name/ze/zenoh-c/package.nix
+++ b/pkgs/by-name/ze/zenoh-c/package.nix
@@ -10,18 +10,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zenoh-c";
-  version = "1.10.1"; # nixpkgs-update: no auto update
+  version = "1.10.2"; # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "eclipse-zenoh";
     repo = "zenoh-c";
     tag = finalAttrs.version;
-    hash = "sha256-d6M0mFgFhjMBwSdqqsPxZ22SKA29sghcc1tbD2CJvV0=";
+    hash = "sha256-jlOuBT+jU+BCCf6h3jxPwvQ2hZ6IRswe+2WjwCJs56A=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src pname version;
-    hash = "sha256-5VILqwKgQVKcQxILPFNGUWDLH5ryYeUz886JVxrUlV4=";
+    hash = "sha256-g43viDgW7MnT+0avfqTyhWXpt3eR91VuuNn9+QnKaPI=";
   };
 
   outputs = [
