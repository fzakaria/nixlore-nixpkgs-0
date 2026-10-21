From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/30] python3Packages.mypy-boto3-marketplace-catalog: 1.43.96 -> 1.43.116
Date: Wed, 21 Oct 2026 09:29:25 +0000
Message-ID: <576752.patch.07b86f92f7f3@nixpkgs.nixlore.dev>
In-Reply-To: <576752@nixpkgs.nixlore.dev>
References: <576752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576752/commits/07b86f92f7f3b1c9fe364b01cc0542ccde60d6db
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 97150e36f23f..ee7712c01702 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -842,8 +842,8 @@ in
       "sha256-ce8c73a1ksdQpCN6cSg5KMkbVqomFNyZnaf7pag9wBg=";
 
   mypy-boto3-marketplace-catalog =
-    buildMypyBoto3Package "marketplace-catalog" "1.43.96"
-      "sha256-REmK4rNiwJUiw+YJxn3beNAO87PZdcb6jUTjWAqxKMk=";
+    buildMypyBoto3Package "marketplace-catalog" "1.43.116"
+      "sha256-Umndz115pLTU0aUCcrjWFlADL7xbZmE3rlspDHFEzxc=";
 
   mypy-boto3-marketplace-entitlement =
     buildMypyBoto3Package "marketplace-entitlement" "1.43.0"
