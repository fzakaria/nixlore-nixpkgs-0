From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opnborg: 0.1.227 -> 0.1.240
Date: Mon, 09 Nov 2026 09:18:56 +0000
Message-ID: <585323.patch.99cbea3306ad@nixpkgs.nixlore.dev>
In-Reply-To: <585323@nixpkgs.nixlore.dev>
References: <585323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585323/commits/99cbea3306adba9545c1101c447b3d8ccb06df89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opnborg/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opnborg/package.nix b/pkgs/by-name/op/opnborg/package.nix
index d1a147a8d10a..59421dfd2dc6 100644
--- a/pkgs/by-name/op/opnborg/package.nix
+++ b/pkgs/by-name/op/opnborg/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "opnborg";
-  version = "0.1.227";
+  version = "0.1.240";
 
   src = fetchFromGitHub {
     owner = "paepckehh";
     repo = "opnborg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-llDlUY9LhvmTe3OuV92vS6PCmb3Vuf5JRrWjtBpgsnU=";
+    hash = "sha256-39gK6nEzCs+yGiOi945htFscGi/NEekwHKpU11Uz41c=";
   };
 
-  vendorHash = "sha256-N/hajOOrF8d/MfTZzbaeA2wLS2oqBegudbthid3rhMo=";
+  vendorHash = "sha256-z0WPtp7yu3sJwA1ymb8HucKntP3yXGxFwESR4qiholE=";
 
   ldflags = [
     "-s"
