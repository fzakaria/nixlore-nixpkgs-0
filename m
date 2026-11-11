From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] python3Packages.mypy-boto3-iotdeviceadvisor: 1.43.0 -> 1.44.0
Date: Wed, 11 Nov 2026 00:07:15 +0000
Message-ID: <586486.patch.94da6c4a25c1@nixpkgs.nixlore.dev>
In-Reply-To: <586486@nixpkgs.nixlore.dev>
References: <586486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586486/commits/94da6c4a25c1d6df755236615d3971ac437c38ef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index df31a7ca4e43..d3e1d8fc3656 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -654,8 +654,8 @@ in
       "sha256-KnsQjmsXPq1VOsgdfPQ8NpXbXJ3ed3nQ6u4xd5SvGHI=";
 
   mypy-boto3-iotdeviceadvisor =
-    buildMypyBoto3Package "iotdeviceadvisor" "1.43.0"
-      "sha256-bHz1uxp2Bito7mcs5VBTYUaI3VmrKnSvtYcPjHIOwbE=";
+    buildMypyBoto3Package "iotdeviceadvisor" "1.44.0"
+      "sha256-2vGcGCVVu8lDy0aTF2UPiv4DDOw6WyvWjha/evNFQ5M=";
 
   mypy-boto3-iotevents =
     buildMypyBoto3Package "iotevents" "1.43.0"
