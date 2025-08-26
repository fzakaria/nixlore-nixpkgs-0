From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/67] python312Packages.mypy-boto3-imagebuilder: 1.40.0 -> 1.40.18
Date: Tue, 26 Aug 2025 20:55:10 +0000
Message-ID: <437266.patch.340190e07cad@nixpkgs.nixlore.dev>
In-Reply-To: <437266@nixpkgs.nixlore.dev>
References: <437266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437266/commits/340190e07cadf2b6f4d8dc8ff7e53b76d875a2c6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 65e8878eb6fb..a77c520b31c6 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -613,8 +613,8 @@ rec {
       "sha256-nOj8fkesQ6iVsoLwa/29LYl9X16UUL13k7M2rTEln0U=";
 
   mypy-boto3-imagebuilder =
-    buildMypyBoto3Package "imagebuilder" "1.40.0"
-      "sha256-Mcp5NCJal9YyJ9bQN9q/M0E/pXvXiDlLGvAqpCo2xLs=";
+    buildMypyBoto3Package "imagebuilder" "1.40.18"
+      "sha256-ESRTEa4C5wrITcd1KyZNVP8fUEgumSoQVpWDnoJz7lc=";
 
   mypy-boto3-importexport =
     buildMypyBoto3Package "importexport" "1.40.0"
