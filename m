From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clementine: 1.4.1-60-g1a3e8b56f -> 1.4.1-63-g93425be49
Date: Wed, 18 Feb 2026 06:43:28 +0000
Message-ID: <491652.patch.1c896f4817ea@nixpkgs.nixlore.dev>
In-Reply-To: <491652@nixpkgs.nixlore.dev>
References: <491652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491652/commits/1c896f4817ea14d47f8c4fb0e120c042572327eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/clementine/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/clementine/default.nix b/pkgs/applications/audio/clementine/default.nix
index 9f50ae01c971..771c2cf4d3ba 100644
--- a/pkgs/applications/audio/clementine/default.nix
+++ b/pkgs/applications/audio/clementine/default.nix
@@ -49,13 +49,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "clementine";
-  version = "1.4.1-60-g1a3e8b56f";
+  version = "1.4.1-63-g93425be49";
 
   src = fetchFromGitHub {
     owner = "clementine-player";
     repo = "Clementine";
     tag = finalAttrs.version;
-    hash = "sha256-FRgTi1Qxzp0vJASNpyANqh4rJX4caxEr0CZOnTHA3Kw=";
+    hash = "sha256-bNu+Hco9cnFZxPKe3/kdQpXjbwICA7ptvCwFEayOmg4=";
   };
 
   nativeBuildInputs = [
