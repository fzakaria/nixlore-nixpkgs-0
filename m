From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] python3Packages.mypy-boto3-mediaconvert: 1.43.117 -> 1.43.126
Date: Mon, 09 Nov 2026 07:41:39 +0000
Message-ID: <585300.patch.946270e649cd@nixpkgs.nixlore.dev>
In-Reply-To: <585300@nixpkgs.nixlore.dev>
References: <585300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585300/commits/946270e649cd24810d9c63bec0f23da4cf8ac439
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 66156ab8cd70..fed254642c3e 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -858,8 +858,8 @@ in
       "sha256-Rq32T+ouVmSaImB54b14OS4oQ9phagWV5Db++qWQwB8=";
 
   mypy-boto3-mediaconvert =
-    buildMypyBoto3Package "mediaconvert" "1.43.117"
-      "sha256-udNCpgg5DAz2CavAB5Lywz7IX8BqRQpM4F3TlC5wrDg=";
+    buildMypyBoto3Package "mediaconvert" "1.43.126"
+      "sha256-T+r9aw3nnlHJFkeb3kTARzDvi3ROLFtAgeMTsnN6cW8=";
 
   mypy-boto3-medialive =
     buildMypyBoto3Package "medialive" "1.43.121"
