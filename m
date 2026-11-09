From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] python3Packages.mypy-boto3-ram: 1.43.0 -> 1.43.126
Date: Mon, 09 Nov 2026 07:41:40 +0000
Message-ID: <585300.patch.3d151114f313@nixpkgs.nixlore.dev>
In-Reply-To: <585300@nixpkgs.nixlore.dev>
References: <585300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585300/commits/3d151114f3130cf9a5a2314e0215442f6fa92787
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index fed254642c3e..75a6e63d721c 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1074,8 +1074,8 @@ in
       "sha256-03OeUgYW+uyCFb8Oj9AVp5adQapyL1hnBSRpLaTx9p0=";
 
   mypy-boto3-ram =
-    buildMypyBoto3Package "ram" "1.43.0"
-      "sha256-7IRVzeDmUM7LceRhz429R8RKeBJEQfVZ96FIHQmfh4Q=";
+    buildMypyBoto3Package "ram" "1.43.126"
+      "sha256-N/tHaOJ7KODyCi2ApQwVQrF9NyJEnnlNAxgkBNwuSb4=";
 
   mypy-boto3-rbin =
     buildMypyBoto3Package "rbin" "1.43.0"
