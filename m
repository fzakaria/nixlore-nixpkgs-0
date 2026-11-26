From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cairo-lang: 2.21.0 -> 2.22.0
Date: Thu, 26 Nov 2026 02:43:33 +0000
Message-ID: <593404.patch.b35ad71288e6@nixpkgs.nixlore.dev>
In-Reply-To: <593404@nixpkgs.nixlore.dev>
References: <593404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593404/commits/b35ad71288e6e0f638747851d2725a21b92f7928
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cairo-lang/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cairo-lang/package.nix b/pkgs/by-name/ca/cairo-lang/package.nix
index fcd6cca98433..bb685c0c710f 100644
--- a/pkgs/by-name/ca/cairo-lang/package.nix
+++ b/pkgs/by-name/ca/cairo-lang/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cairo";
-  version = "2.21.0";
+  version = "2.22.0";
 
   src = fetchFromGitHub {
     owner = "starkware-libs";
     repo = "cairo";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-h5oQbpumzl1oJb5GAaiQhp2Yk4efF+oYTNdeZxrE02Y=";
+    hash = "sha256-z7V+qL6tOOYt3gmMm0T/l+PKLtBRUh3am6+zcQvB6ak=";
   };
 
-  cargoHash = "sha256-SMfqU2DH20CHu/lsYex0F7c9DClMYCL2kgWeqxw1LW0=";
+  cargoHash = "sha256-qU8JFOV9J8cBEpJOvlenq9BsGI/g5fb4QoOIA4H1mmY=";
 
   # openssl crate requires perl during build process
   nativeBuildInputs = [
