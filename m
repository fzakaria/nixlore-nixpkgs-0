From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] stardust-xr-atmosphere: 0.51.1 -> 0.52.0
Date: Wed, 21 Oct 2026 20:51:48 +0000
Message-ID: <577010.patch.b90ae2484a85@nixpkgs.nixlore.dev>
In-Reply-To: <577010@nixpkgs.nixlore.dev>
References: <577010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577010/commits/b90ae2484a85aee4523f1c17bdd2f615b3005377
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stardust-xr-atmosphere/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stardust-xr-atmosphere/package.nix b/pkgs/by-name/st/stardust-xr-atmosphere/package.nix
index c6ea17830f86..ad7a0b3b2a3c 100644
--- a/pkgs/by-name/st/stardust-xr-atmosphere/package.nix
+++ b/pkgs/by-name/st/stardust-xr-atmosphere/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stardust-xr-atmosphere";
-  version = "0.51.1";
+  version = "0.52.0";
 
   src = fetchFromGitHub {
     owner = "stardustxr";
     repo = "atmosphere";
     tag = finalAttrs.version;
-    hash = "sha256-FH9Y+p17bGczRhLEfxVqc1peg9Aubw1pu7QOYb6RWvc=";
+    hash = "sha256-A0rGFN0Uen4d1vPNKnbWsK/zsSN2HUN81p7cuEbHQQs=";
   };
 
-  cargoHash = "sha256-TVAm6BdIAE+gxWkpEUqF3R99UKhIGGSZK9qQ7urR7Uc=";
+  cargoHash = "sha256-31OtWRIMG2yY20v/m1LnJJINH1k1Q6vTnlolMCFS/sY=";
 
   postInstall = ''
     mkdir -p $out/share/atmosphere
