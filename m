From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] python312Packages.mypy-boto3-iotdeviceadvisor: 1.39.0 -> 1.40.0
Date: Fri, 01 Aug 2025 19:21:37 +0000
Message-ID: <430197.patch.6b77f4df9d35@nixpkgs.nixlore.dev>
In-Reply-To: <430197@nixpkgs.nixlore.dev>
References: <430197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430197/commits/6b77f4df9d3571479719c39ae6ec7767eddcfbc6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 866b48aae906..db9668039e0d 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -658,8 +658,8 @@ rec {
       "sha256-llbeFHGDeVXv++P6wtIh+lwMbVlNPIpDim7s5Ux4MV8=";
 
   mypy-boto3-iotdeviceadvisor =
-    buildMypyBoto3Package "iotdeviceadvisor" "1.39.0"
-      "sha256-rYqJJC55Eh8uQ+tQyGt1fY+BCSRyA9mdpyHTc4MmQ38=";
+    buildMypyBoto3Package "iotdeviceadvisor" "1.40.0"
+      "sha256-mo2XR9wv93818e+usfVTp3m/NbZndY8bSbiTZa+TrSI=";
 
   mypy-boto3-iotevents =
     buildMypyBoto3Package "iotevents" "1.39.0"
