From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] angrr: 0.2.7 -> 0.2.8
Date: Sun, 22 Nov 2026 20:04:26 +0000
Message-ID: <591826.patch.16e286a69f92@nixpkgs.nixlore.dev>
In-Reply-To: <591826@nixpkgs.nixlore.dev>
References: <591826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591826/commits/16e286a69f923bcc1da2d608128d6d6ae5344ea2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/angrr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/angrr/package.nix b/pkgs/by-name/an/angrr/package.nix
index 0351e1f67d14..4ada155c003e 100644
--- a/pkgs/by-name/an/angrr/package.nix
+++ b/pkgs/by-name/an/angrr/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "angrr";
-  version = "0.2.7";
+  version = "0.2.8";
 
   src = fetchFromGitHub {
     owner = "linyinfeng";
     repo = "angrr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XsFuvWur9KaZaIT4IkgiXRtom/Hcn6xnJt8lbvpYu94=";
+    hash = "sha256-N08zW9dNAd9jBTWpXfcayJH/afW6/blZI7MY91STqpE=";
   };
 
-  cargoHash = "sha256-QZxEVHd1RoN7Qxouj5cScvbK6Y0FLMH3zXKr07/Cyes=";
+  cargoHash = "sha256-rnwKuQqzzb918IaHmbMcJFL8nnGB8T6NTDVNb4ngvaU=";
 
   buildAndTestSubdir = "angrr";
 
