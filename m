From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttt: 1.8.0 -> 1.10.0
Date: Mon, 02 Nov 2026 09:57:11 +0000
Message-ID: <582168.patch.4d16eb0cada1@nixpkgs.nixlore.dev>
In-Reply-To: <582168@nixpkgs.nixlore.dev>
References: <582168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582168/commits/4d16eb0cada1f106b829498dad14385d5997d52a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tt/ttt/package.nix b/pkgs/by-name/tt/ttt/package.nix
index 9de0351243ff..682ea766474e 100644
--- a/pkgs/by-name/tt/ttt/package.nix
+++ b/pkgs/by-name/tt/ttt/package.nix
@@ -6,17 +6,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "ttt";
-  version = "1.8.0";
+  version = "1.10.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "eugenioenko";
     repo = "ttt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ousuIOWk3TRvPB3cilTXHhhAia0Hn+MUykr7uotA7f8=";
+    hash = "sha256-OM7lZgqOiGIyk+bOnOl95Iy8JKte68Q2gJGaeTb4XB0=";
   };
 
-  vendorHash = "sha256-DUyYhsMzjyhW2vtMRkSUKVBvcgJYZi5iUNVKw48l3+Q=";
+  vendorHash = "sha256-Rlv/akRDQwbbpGblCaVoWRPQnspg0Ijt7bpm3jYmDeE=";
 
   ldflags = [
     "-s"
