From: "Aleksandr Krotov" <san.crot@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swayosd: 0.3.1 -> 0.3.2 https://github.com/ErikReider/SwayOSD/releases/tag/v0.3.2
Date: Thu, 10 Sep 2026 13:39:17 +0000
Message-ID: <561918.patch.b8967eee6adf@nixpkgs.nixlore.dev>
In-Reply-To: <561918@nixpkgs.nixlore.dev>
References: <561918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561918/commits/b8967eee6adf781745b9daf2c3a7d76bba29e3ef
X-GitHub-Login: AzazKamaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swayosd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sw/swayosd/package.nix b/pkgs/by-name/sw/swayosd/package.nix
index 86c3126dc405..e4d5a1b35b76 100644
--- a/pkgs/by-name/sw/swayosd/package.nix
+++ b/pkgs/by-name/sw/swayosd/package.nix
@@ -22,18 +22,18 @@
 }:
 stdenv.mkDerivation rec {
   pname = "swayosd";
-  version = "0.3.1";
+  version = "0.3.2";
 
   src = fetchFromGitHub {
     owner = "ErikReider";
     repo = "SwayOSD";
     rev = "v${version}";
-    hash = "sha256-NX2+QKQ7iSOkPls+nWMbwkrlK5TTMu8kGajSqJ0oGWI=";
+    hash = "sha256-jlwJw7PZCdJAGhB9/exAO95io1/0DiCTCR83u/yRpqI=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-BctsgIuzVCt2dJlu/rNVheWZu0TGyw4hzsotUZlKmMw=";
+    hash = "sha256-G7NuqFBTleUYW9b7EhmdLVl8XCnqwcmXqgpWYNA3r3Q=";
   };
 
   nativeBuildInputs = [
