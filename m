From: "Christopher Dieringer" <cdaringe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sm64coopdx 1.3 -> 1.3.2
Date: Sat, 20 Sep 2025 23:32:18 +0000
Message-ID: <444800.patch.0f1248096b03@nixpkgs.nixlore.dev>
In-Reply-To: <444800@nixpkgs.nixlore.dev>
References: <444800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444800/commits/0f1248096b03e4bd464896372bb0969fbe494943
X-GitHub-Login: cdaringe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/sm64coopdx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sm/sm64coopdx/package.nix b/pkgs/by-name/sm/sm64coopdx/package.nix
index cc5a4cafa36a..d633c9b81f97 100644
--- a/pkgs/by-name/sm/sm64coopdx/package.nix
+++ b/pkgs/by-name/sm/sm64coopdx/package.nix
@@ -37,13 +37,13 @@ in
 # note: there is a generic builder in pkgs/games/sm64ex/generic.nix that is meant to help build sm64ex and its forks; however sm64coopdx has departed significantly enough in its build that it doesn't make sense to use that other than the baseRom derivation
 stdenv.mkDerivation (finalAttrs: {
   pname = "sm64coopdx";
-  version = "1.3.0";
+  version = "1.3.2";
 
   src = fetchFromGitHub {
     owner = "coop-deluxe";
     repo = "sm64coopdx";
-    rev = "v1.3"; # it seems coopdx has taken on some stylistic versioning...
-    hash = "sha256-ssbvNnBBxahzJRIX5Vhze+Nfh3ADoy+NrUIF2RZHye8=";
+    rev = "v1.3.2"; # it seems coopdx has taken on some stylistic versioning...
+    hash = "sha256:37cbb0c7658a3129d14709881e21243348fe225bfba060e8bcdb7222b4b0496a";
   };
 
   nativeBuildInputs = [ makeWrapper ];
