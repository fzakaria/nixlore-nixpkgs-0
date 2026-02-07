From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] lichess-external-engine: add pyproject false
Date: Sat, 07 Feb 2026 11:39:18 +0000
Message-ID: <487931.patch.62dd24376d07@nixpkgs.nixlore.dev>
In-Reply-To: <487931@nixpkgs.nixlore.dev>
References: <487931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487931/commits/62dd24376d07250d9594539f5a69ab378bf58bc6
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/li/lichess-external-engine/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lichess-external-engine/package.nix b/pkgs/by-name/li/lichess-external-engine/package.nix
index 8cc69ee82d0d..c8a388127917 100644
--- a/pkgs/by-name/li/lichess-external-engine/package.nix
+++ b/pkgs/by-name/li/lichess-external-engine/package.nix
@@ -8,7 +8,7 @@
 buildPythonApplication (finalAttrs: {
   pname = "lichess-external-engine";
   version = "a6ef15a8e395eb609535857aabf18837ea7696cf";
-  format = "other";
+  pyproject = false;
 
   src = fetchFromGitHub {
     owner = "lichess-org";
