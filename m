From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] froide: 0-unstable-2025-07-01 -> 5.0.0
Date: Sun, 31 Aug 2025 08:49:18 +0000
Message-ID: <438832.patch.697790f35544@nixpkgs.nixlore.dev>
In-Reply-To: <438832@nixpkgs.nixlore.dev>
References: <438832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438832/commits/697790f355447d39ff5e6130a556eb8b743c5b89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/froide/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/froide/package.nix b/pkgs/by-name/fr/froide/package.nix
index e4cf9a7cbcc2..a6ac89308447 100644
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
