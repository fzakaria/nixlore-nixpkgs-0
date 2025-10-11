From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] froide: 0-unstable-2025-09-10 -> 5.0.0
Date: Sat, 11 Oct 2025 10:28:57 +0000
Message-ID: <450958.patch.56b4529f6a97@nixpkgs.nixlore.dev>
In-Reply-To: <450958@nixpkgs.nixlore.dev>
References: <450958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450958/commits/56b4529f6a9753ce3ae5c67dc530556ba350ef6e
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
