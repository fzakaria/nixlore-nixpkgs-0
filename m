From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bibiman: 0.19.5 -> 0.19.6
Date: Sat, 21 Nov 2026 10:25:08 +0000
Message-ID: <591233.patch.0c712e915305@nixpkgs.nixlore.dev>
In-Reply-To: <591233@nixpkgs.nixlore.dev>
References: <591233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591233/commits/0c712e91530536f7bb43d56b532187593ab68e05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bibiman/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bibiman/package.nix b/pkgs/by-name/bi/bibiman/package.nix
index acbfab2f616d..e4466db58eea 100644
--- a/pkgs/by-name/bi/bibiman/package.nix
+++ b/pkgs/by-name/bi/bibiman/package.nix
@@ -9,13 +9,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bibiman";
-  version = "0.19.5";
+  version = "0.19.6";
 
   src = fetchFromCodeberg {
     owner = "lukeflo";
     repo = "bibiman";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mBd5egAcoj6+UTazSzVVma9oct5hns5BsCkhgcpPANs=";
+    hash = "sha256-JWUDynaQHveJRGgD5aeGrXMOK8m5qi1VQMI7pGS6pcI=";
   };
 
   cargoHash = "sha256-AvbJmo9S0rKZPDzbTsUxEpB7eQPTpl/ShYEu/ANA94I=";
