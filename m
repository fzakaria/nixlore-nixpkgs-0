From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heroku: 11.11.0 -> 11.14.0
Date: Wed, 28 Oct 2026 13:52:01 +0000
Message-ID: <580064.patch.ea7bbc6d5f24@nixpkgs.nixlore.dev>
In-Reply-To: <580064@nixpkgs.nixlore.dev>
References: <580064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580064/commits/ea7bbc6d5f24399a61cf9ce2e0ab630e6dd495c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heroku/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/heroku/package.nix b/pkgs/by-name/he/heroku/package.nix
index bb4c95a14c25..bd18edfad0b5 100644
--- a/pkgs/by-name/he/heroku/package.nix
+++ b/pkgs/by-name/he/heroku/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation {
   pname = "heroku";
-  version = "11.11.0";
+  version = "11.14.0";
 
   src = fetchzip {
-    url = "https://cli-assets.heroku.com/versions/11.11.0/052296c/heroku-v11.11.0-052296c-linux-x64.tar.xz";
-    hash = "sha256-p+TqmTh+Dyb71zf1eO0llVopn/Fof4r5cNWMj8yIUto=";
+    url = "https://cli-assets.heroku.com/versions/11.14.0/847d18e/heroku-v11.14.0-847d18e-linux-x64.tar.xz";
+    hash = "sha256-o+LK7wDbpwa/F/wBuQ2u+/RMnhHOni7IqXnFxYfedBU=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
