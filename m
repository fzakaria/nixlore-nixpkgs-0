From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] python312Packages.mypy-boto3-internetmonitor: 1.41.0 -> 1.42.3
Date: Fri, 05 Dec 2025 14:38:07 +0000
Message-ID: <468128.patch.a7d3f9f08504@nixpkgs.nixlore.dev>
In-Reply-To: <468128@nixpkgs.nixlore.dev>
References: <468128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468128/commits/a7d3f9f0850408f0f76db09ab74b55e44afc2d0b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 8f00247e4f96..8bbac99a02d7 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -629,8 +629,8 @@ in
       "sha256-IKwZ61X8n8l9uwMEDicCK25g/Va77+xrpd6qLMal0z0=";
 
   mypy-boto3-internetmonitor =
-    buildMypyBoto3Package "internetmonitor" "1.41.0"
-      "sha256-/8GwJ1D03NOALWKr4fOa3lCvgyQNePatBLNTT5Eyc2c=";
+    buildMypyBoto3Package "internetmonitor" "1.42.3"
+      "sha256-rXXlHFkPI9DeMO2j+a0kLrieNt73t8//2UnUM2JskfI=";
 
   mypy-boto3-iot =
     buildMypyBoto3Package "iot" "1.41.0"
