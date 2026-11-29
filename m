From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slidev-cli: 53.2.0 -> 53.2.1
Date: Sun, 29 Nov 2026 21:06:10 +0000
Message-ID: <595225.patch.31224a53a4e3@nixpkgs.nixlore.dev>
In-Reply-To: <595225@nixpkgs.nixlore.dev>
References: <595225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595225/commits/31224a53a4e3c80dd51cdeef564433612caa983a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slidev-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sl/slidev-cli/package.nix b/pkgs/by-name/sl/slidev-cli/package.nix
index 1ead8eaf923e..96def6ea4014 100644
--- a/pkgs/by-name/sl/slidev-cli/package.nix
+++ b/pkgs/by-name/sl/slidev-cli/package.nix
@@ -13,13 +13,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "slidev-cli";
-  version = "53.2.0";
+  version = "53.2.1";
 
   src = fetchFromGitHub {
     owner = "slidevjs";
     repo = "slidev";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tcq45e8Taiw3pz+HNtoy8iE74q8O1zb+r3sqZ5RKoag=";
+    hash = "sha256-iEw9zi1X2kWcIpwf0CkjAEhoQHGDuISYw+h6bEAqdw0=";
   };
 
   postPatch = ''
