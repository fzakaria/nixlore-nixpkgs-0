From: "Heinz Deinhart" <heinz@nix.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddnet: 19.8.3 -> 20.0
Date: Sat, 29 Aug 2026 19:23:35 +0000
Message-ID: <557793.patch.e034c36ec65b@nixpkgs.nixlore.dev>
In-Reply-To: <557793@nixpkgs.nixlore.dev>
References: <557793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557793/commits/e034c36ec65bfb909de06a1078897ba8623b8f8c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://ddnet.org/downloads/#20.0
https://github.com/ddnet/ddnet/compare/19.8.3...20.0
(cherry picked from commit f770abf715c938193a693bfe579a9d5a38cd25fc)
---
 pkgs/by-name/dd/ddnet/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dd/ddnet/package.nix b/pkgs/by-name/dd/ddnet/package.nix
index d28885b64238..843c71ed2cc3 100644
--- a/pkgs/by-name/dd/ddnet/package.nix
+++ b/pkgs/by-name/dd/ddnet/package.nix
@@ -31,18 +31,18 @@
 
 stdenv.mkDerivation rec {
   pname = "ddnet";
-  version = "19.8.3";
+  version = "20.0";
 
   src = fetchFromGitHub {
     owner = "ddnet";
     repo = "ddnet";
     tag = version;
-    hash = "sha256-/SfUDliB6fdc/yf2yVXHiqYlH+cIIoxz3RkP8SxsgA4=";
+    hash = "sha256-xFz4F7Gh8H3qxe6axjDHg0lg9aDbmLjNpzRHqdJyXUs=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-VKGc4LQjt2FHbELLBKtV8rKpxjGBrzlA3m9BSdZ/6Z0=";
+    hash = "sha256-n+1SlgmjSe0ul/iuK3kjTGSvyYwdxwcRrCAnZyavZA8=";
   };
 
   nativeBuildInputs = [
