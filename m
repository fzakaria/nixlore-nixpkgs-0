From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prst: 13.3 -> 14.0
Date: Mon, 20 Jul 2026 19:53:01 +0000
Message-ID: <543962.patch.eb604bb8163e@nixpkgs.nixlore.dev>
In-Reply-To: <543962@nixpkgs.nixlore.dev>
References: <543962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543962/commits/eb604bb8163ee493bcf7b49174cdd515974750b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prst/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prst/package.nix b/pkgs/by-name/pr/prst/package.nix
index 865387dcfe3e..261abf5b0d91 100644
--- a/pkgs/by-name/pr/prst/package.nix
+++ b/pkgs/by-name/pr/prst/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "prst";
-  version = "13.3";
+  version = "14.0";
 
   src = fetchFromGitHub {
     owner = "patnashev";
     repo = "prst";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-J+45JwkA/z3HmzO9J6RVVXutUAVSzOXDMkyUR3zSh9E=";
+    hash = "sha256-41yUbSpUwV2jh8jSZjGb8X9YNc+UaS3jRaKtbaEVamA=";
     fetchSubmodules = true;
   };
 
