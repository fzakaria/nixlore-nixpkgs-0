From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cbconvert: 1.2.0 -> 1.3.0
Date: Thu, 03 Dec 2026 20:06:44 +0000
Message-ID: <597189.patch.9da6c8582f7e@nixpkgs.nixlore.dev>
In-Reply-To: <597189@nixpkgs.nixlore.dev>
References: <597189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597189/commits/9da6c8582f7e3930808c4bec28848eb73427ac68
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cb/cbconvert/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cb/cbconvert/package.nix b/pkgs/by-name/cb/cbconvert/package.nix
index f19a6a1859b9..2585dc42a13b 100644
--- a/pkgs/by-name/cb/cbconvert/package.nix
+++ b/pkgs/by-name/cb/cbconvert/package.nix
@@ -13,18 +13,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "cbconvert";
-  version = "1.2.0";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "gen2brain";
     repo = "cbconvert";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-fLAVX3AlHUp2jmb8AiFeqB4IhVcWxYk0tkjvwWiKwPc=";
+    hash = "sha256-8SoeWLhFDYDQb0oex52Q9f0gT8qGNPQ2gE292cMKI0E=";
   };
 
   env.GOWORK = "off";
 
-  vendorHash = "sha256-lR1ZbEDNjJ9+bl8ijdI5/ifC5uIB1rdbnXQh5D2T7NM=";
+  vendorHash = "sha256-9KNvhy1yoEUVm3EhV2PiMoionjyzOY9Iwqbgor/4DYQ=";
   modRoot = "cmd/cbconvert";
 
   # The extlib tag forces the github.com/gen2brain/go-unarr module to use external libraries instead of bundled ones.
