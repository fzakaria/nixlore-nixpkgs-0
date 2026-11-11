From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] python3Packages.mypy-boto3-iot: 1.43.102 -> 1.44.0
Date: Wed, 11 Nov 2026 00:07:12 +0000
Message-ID: <586486.patch.c162ec3c6f04@nixpkgs.nixlore.dev>
In-Reply-To: <586486@nixpkgs.nixlore.dev>
References: <586486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586486/commits/c162ec3c6f044333de42079e7126680092b88b29
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 560c4143397b..0c9043aa2226 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -630,8 +630,8 @@ in
       "sha256-dZdl4fR5wOAfsF66ckTid2OAYci9PtgLIhVwUKESK14=";
 
   mypy-boto3-iot =
-    buildMypyBoto3Package "iot" "1.43.102"
-      "sha256-qfQMt9j0uGs43E5tUNJ9JI6proP1ST8TTp0YPMriTyw=";
+    buildMypyBoto3Package "iot" "1.44.0"
+      "sha256-aYobupi/fVHCqe40ukUzjTcut92Bp0L+FpmUEQvfBgo=";
 
   mypy-boto3-iot-data =
     buildMypyBoto3Package "iot-data" "1.43.17"
