From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-manager: 0-unstable-2026-02-18 -> 0-unstable-2026-03-04
Date: Wed, 25 Feb 2026 18:34:09 +0000
Message-ID: <494113.patch.ab9eed2fa5bc@nixpkgs.nixlore.dev>
In-Reply-To: <494113@nixpkgs.nixlore.dev>
References: <494113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494113/commits/ab9eed2fa5bcdf05faec5daa4d72ee4c4e4245f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/home-manager/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/home-manager/package.nix b/pkgs/by-name/ho/home-manager/package.nix
index 0a4546bd51f0..ed6c50dc4ef4 100644
--- a/pkgs/by-name/ho/home-manager/package.nix
+++ b/pkgs/by-name/ho/home-manager/package.nix
@@ -19,14 +19,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "home-manager";
-  version = "0-unstable-2026-02-18";
+  version = "0-unstable-2026-03-04";
 
   src = fetchFromGitHub {
     name = "home-manager-source";
     owner = "nix-community";
     repo = "home-manager";
-    rev = "b3ccd4bb262f4e6d3248b46cede92b90c4a42094";
-    hash = "sha256-xK5kl3OBZaF1VwziVMX+SZ2LT9Fbu5o8vRDt78uR7no=";
+    rev = "5a75730e6f21ee624cbf86f4915c6e7489c74acc";
+    hash = "sha256-jl+DJB2DUx7EbWLRng+6HNWW/1/VQOnf0NsQB4PlA7I=";
   };
 
   nativeBuildInputs = [
