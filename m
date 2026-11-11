From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] python3Packages.mypy-boto3-kafkaconnect: 1.43.121 -> 1.44.0
Date: Wed, 11 Nov 2026 00:07:26 +0000
Message-ID: <586486.patch.aa2d75262c53@nixpkgs.nixlore.dev>
In-Reply-To: <586486@nixpkgs.nixlore.dev>
References: <586486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586486/commits/aa2d75262c53702896f19a75c1ad5a71cf961d1b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 21c7c1bb9905..bdb61a327b01 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -710,8 +710,8 @@ in
       "sha256-ZxYHL5Icvpm3AjT6MjYeI26Dg2p9rj8z1u/Nd1Vw2i8=";
 
   mypy-boto3-kafkaconnect =
-    buildMypyBoto3Package "kafkaconnect" "1.43.121"
-      "sha256-kbW/2auiFuhnF0vV6MqyRPVcDgp8kFyITATICGPVpiA=";
+    buildMypyBoto3Package "kafkaconnect" "1.44.0"
+      "sha256-q+Tnmh/V17hFstRU4hdifr+C7uklapCndCqkJhFiBOQ=";
 
   mypy-boto3-kendra =
     buildMypyBoto3Package "kendra" "1.43.23"
