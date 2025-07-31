From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] python312Packages.mypy-boto3-directconnect: 1.39.0 -> 1.39.15
Date: Thu, 31 Jul 2025 08:20:07 +0000
Message-ID: <429779.patch.c7a3749f868b@nixpkgs.nixlore.dev>
In-Reply-To: <429779@nixpkgs.nixlore.dev>
References: <429779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429779/commits/c7a3749f868bf52204420b3d9469f25b41b9e044
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 53a112d50afc..3c95546d1a7e 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -402,8 +402,8 @@ rec {
       "sha256-XvsOw+bVoIdYB8OSMzE2iEl0G+e4oE43DQhVvU/OVT0=";
 
   mypy-boto3-directconnect =
-    buildMypyBoto3Package "directconnect" "1.39.0"
-      "sha256-nZ0sCq2q66BUPV0jDMzJIfdfzTUUiHFBQWDZDL4dM34=";
+    buildMypyBoto3Package "directconnect" "1.39.15"
+      "sha256-/R7lpee+9kQRbrHVE1uPnd7HZcNrwOZlF39wnAMJJqI=";
 
   mypy-boto3-discovery =
     buildMypyBoto3Package "discovery" "1.39.0"
