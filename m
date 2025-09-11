From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] froide: 0-unstable-2025-07-01 -> 5.0.0
Date: Thu, 11 Sep 2025 19:35:27 +0000
Message-ID: <442160.patch.c7d3d106c5d4@nixpkgs.nixlore.dev>
In-Reply-To: <442160@nixpkgs.nixlore.dev>
References: <442160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442160/commits/c7d3d106c5d4516c5417e13bebf5cbfea99388e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/froide/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/froide/package.nix b/pkgs/by-name/fr/froide/package.nix
index 8b5e9ffc64d9..1ee9ca72382d 100644
--- a/pkgs/by-name/fr/froide/package.nix
+++ b/pkgs/by-name/fr/froide/package.nix
@@ -39,7 +39,7 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "froide";
-  version = "0-unstable-2025-07-01";
+  version = "5.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
