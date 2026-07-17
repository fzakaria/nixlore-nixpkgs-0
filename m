From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/44] python3Packages.mypy-boto3-organizations: 1.43.16 -> 1.43.52
Date: Fri, 17 Jul 2026 07:50:56 +0000
Message-ID: <542846.patch.65e789bd8599@nixpkgs.nixlore.dev>
In-Reply-To: <542846@nixpkgs.nixlore.dev>
References: <542846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542846/commits/65e789bd85999bb970b2b72763fb6c8c6aa7cbfe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index d61363c4cad4..093191742f88 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -982,8 +982,8 @@ in
       "sha256-JEuEjo0htTuDCZx2nNJK2Zq59oSUqkMf4BrNamerfVk=";
 
   mypy-boto3-organizations =
-    buildMypyBoto3Package "organizations" "1.43.16"
-      "sha256-lSQJoqaR7rT3Z3OSgFNDbbmfcDfNPmhqV4aAyC1R1+w=";
+    buildMypyBoto3Package "organizations" "1.43.52"
+      "sha256-Z3hs0TLev/W3O9GI7k9oo3gSR9lRkn/dlo46ILyMDWo=";
 
   mypy-boto3-osis =
     buildMypyBoto3Package "osis" "1.43.0"
