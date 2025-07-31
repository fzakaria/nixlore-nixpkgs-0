From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] python312Packages.mypy-boto3-ds: 1.39.0 -> 1.39.17
Date: Thu, 31 Jul 2025 08:20:09 +0000
Message-ID: <429779.patch.6768fc82c36c@nixpkgs.nixlore.dev>
In-Reply-To: <429779@nixpkgs.nixlore.dev>
References: <429779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429779/commits/6768fc82c36c3778c4d363fdc2e160a1d8d7418b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 75410bcd76fe..ef69cbd8afd1 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -430,8 +430,8 @@ rec {
       "sha256-g3IS+edRJ9S9fFsyVBBlnWwIJoW9Ns20UCBDuuHyePk=";
 
   mypy-boto3-ds =
-    buildMypyBoto3Package "ds" "1.39.0"
-      "sha256-ABkyx8NyvuPd8ABdsE7UDbFXUkoW/pKU0/rq9p71zq8=";
+    buildMypyBoto3Package "ds" "1.39.17"
+      "sha256-+jnIvjs+AWAkDLxGwuYghUSdskv6ZnYqLVjXWwgY3NE=";
 
   mypy-boto3-dynamodb =
     buildMypyBoto3Package "dynamodb" "1.39.0"
