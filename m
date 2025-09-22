From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] froide: 0-unstable-2025-09-10 -> 5.0.0
Date: Mon, 22 Sep 2025 18:59:38 +0000
Message-ID: <445301.patch.f4c0e5bc2875@nixpkgs.nixlore.dev>
In-Reply-To: <445301@nixpkgs.nixlore.dev>
References: <445301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445301/commits/f4c0e5bc28752290b79ea81b035442940186c9f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/froide/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/froide/package.nix b/pkgs/by-name/fr/froide/package.nix
index d80d15e03bd2..94a6b85dfed8 100644
--- a/pkgs/by-name/fr/froide/package.nix
+++ b/pkgs/by-name/fr/froide/package.nix
@@ -39,7 +39,7 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "froide";
-  version = "0-unstable-2025-09-10";
+  version = "5.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
