From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.mypy-boto3-lambda: 1.43.110 -> 1.43.112
Date: Tue, 13 Oct 2026 06:41:10 +0000
Message-ID: <573508.patch.6509b644995d@nixpkgs.nixlore.dev>
In-Reply-To: <573508@nixpkgs.nixlore.dev>
References: <573508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573508/commits/6509b644995dcf75a8db98480a088a755cf52576
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index b51f9c0705e2..61faccde60d5 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -766,8 +766,8 @@ in
       "sha256-gYTCgaRwH3zKi6gg4MC8DUwXQT+jZO6lqc/vi+JUahU=";
 
   mypy-boto3-lambda =
-    buildMypyBoto3Package "lambda" "1.43.110"
-      "sha256-bPyTyZgiXeKDD10SJoTuSrhHmjF1uPIhaos6nG4nWio=";
+    buildMypyBoto3Package "lambda" "1.43.112"
+      "sha256-rUNkxfNaC6DhtnrHiaApasAP3tnwIB/TBgUwlJkEgs8=";
 
   mypy-boto3-lex-models =
     buildMypyBoto3Package "lex-models" "1.43.3"
