From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] searxng: 0-unstable-2026-10-02 -> 0-unstable-2026-10-13
Date: Wed, 14 Oct 2026 12:00:36 +0000
Message-ID: <573980.patch.98d66d596ae1@nixpkgs.nixlore.dev>
In-Reply-To: <573980@nixpkgs.nixlore.dev>
References: <573980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573980/commits/98d66d596ae15cc0fe381d84be1922a905cc62be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/searxng/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
index 1a1a35b27049..9185066b7fab 100644
--- a/pkgs/by-name/se/searxng/package.nix
+++ b/pkgs/by-name/se/searxng/package.nix
@@ -12,14 +12,14 @@ let
 in
 python.pkgs.buildPythonPackage (finalAttrs: {
   pname = "searxng";
-  version = "0-unstable-2026-10-02";
+  version = "0-unstable-2026-10-13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "searxng";
     repo = "searxng";
-    rev = "19ffbcd30686e4008392e93de164200510dfb9d8";
-    hash = "sha256-iYItwi8cZvJLpnNW3VXQtTNwZMe3DKtAYe4F/VFbjhw=";
+    rev = "22c64b8d394b680c7ea96be25f36dad14126420a";
+    hash = "sha256-QD4ZX94b7UYoUwbkBAcJeXlyvrHVWg8khrWTPluEYiY=";
   };
 
   postPatch = ''
