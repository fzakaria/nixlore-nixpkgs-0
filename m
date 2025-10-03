From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] froide: 0-unstable-2025-09-10 -> 5.0.0
Date: Fri, 03 Oct 2025 23:08:15 +0000
Message-ID: <448372.patch.9f57339ce5ef@nixpkgs.nixlore.dev>
In-Reply-To: <448372@nixpkgs.nixlore.dev>
References: <448372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448372/commits/9f57339ce5ef4908807a4e29c17ee8e6eb1132e7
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
