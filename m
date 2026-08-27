From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-manager: 0-unstable-2026-08-06 -> 0-unstable-2026-11-09
Date: Thu, 27 Aug 2026 10:13:48 +0000
Message-ID: <557000.patch.f89cd12283bb@nixpkgs.nixlore.dev>
In-Reply-To: <557000@nixpkgs.nixlore.dev>
References: <557000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557000/commits/f89cd12283bb98267680aeb0d940c94900aac54e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/home-manager/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/home-manager/package.nix b/pkgs/by-name/ho/home-manager/package.nix
index 031f25b584fb..9b7ece34ec12 100644
--- a/pkgs/by-name/ho/home-manager/package.nix
+++ b/pkgs/by-name/ho/home-manager/package.nix
@@ -18,14 +18,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "home-manager";
-  version = "0-unstable-2026-08-06";
+  version = "0-unstable-2026-11-09";
 
   src = fetchFromGitHub {
     name = "home-manager-source";
     owner = "nix-community";
     repo = "home-manager";
-    rev = "7834e82588860aaf780cec1366524456a70898d7";
-    hash = "sha256-TIDlLTLI1/pB7IqgjzcKQjpODQsZE2oII4XGG9B6KjI=";
+    rev = "82ce401aa350502897c3f2e85f384d61cd3b0b6d";
+    hash = "sha256-rkrJwLgLSHBnXfgoSKIDa+2LLGdTqynsV3GAxOTGhUU=";
   };
 
   nativeBuildInputs = [
