From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansilove: 4.2.2 -> 4.2.3
Date: Mon, 02 Nov 2026 02:39:08 +0000
Message-ID: <582059.patch.5d27015e0f79@nixpkgs.nixlore.dev>
In-Reply-To: <582059@nixpkgs.nixlore.dev>
References: <582059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582059/commits/5d27015e0f795bb17bb8c041c7fb5560fd957357
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansilove/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/ansilove/package.nix b/pkgs/by-name/an/ansilove/package.nix
index 48103af07be7..8655143d24a5 100644
--- a/pkgs/by-name/an/ansilove/package.nix
+++ b/pkgs/by-name/an/ansilove/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ansilove";
-  version = "4.2.2";
+  version = "4.2.3";
 
   src = fetchFromGitHub {
     owner = "ansilove";
     repo = "ansilove";
     tag = finalAttrs.version;
-    hash = "sha256-U8SKh+GBwtuJbHeB7x430YmbOdS38CIBsNXCWvs8XY8=";
+    hash = "sha256-D5EVzottTsMu2+o2nhLKWVsHrUJumt13/Dstckz9jeo=";
   };
 
   nativeBuildInputs = [
