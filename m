From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] python3Packages.mypy-boto3-lex-runtime: 1.43.0 -> 1.44.0
Date: Wed, 11 Nov 2026 00:07:42 +0000
Message-ID: <586486.patch.feef454262bb@nixpkgs.nixlore.dev>
In-Reply-To: <586486@nixpkgs.nixlore.dev>
References: <586486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586486/commits/feef454262bbe1f400fa97f349c97a782fd8f7a9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 292bd0777757..9571948f663e 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -774,8 +774,8 @@ in
       "sha256-xg8W8eojoZAbMoiaC3dAacvUbreqbl9dOoJMv55LN3o=";
 
   mypy-boto3-lex-runtime =
-    buildMypyBoto3Package "lex-runtime" "1.43.0"
-      "sha256-1kE3yNQBw8a1bYq3xMfAEfqW2p4FduGQ/uAJjI81xds=";
+    buildMypyBoto3Package "lex-runtime" "1.44.0"
+      "sha256-MbMYBMhVkglu9zfZuyqsSYlUtlRs7OtGFrAACNKTg6M=";
 
   mypy-boto3-lexv2-models =
     buildMypyBoto3Package "lexv2-models" "1.43.117"
