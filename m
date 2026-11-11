From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] python3Packages.mypy-boto3-events: 1.43.102 -> 1.44.0
Date: Wed, 11 Nov 2026 00:06:46 +0000
Message-ID: <586486.patch.c79b3ba64d22@nixpkgs.nixlore.dev>
In-Reply-To: <586486@nixpkgs.nixlore.dev>
References: <586486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586486/commits/c79b3ba64d22c1bb0a1f0d395eb13a496f7214d5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index c465c285b0d4..1a51e16ea519 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -515,8 +515,8 @@ in
       "sha256-F8Y5qtAVUw9va8MH7B/+r9lS5uxxA5cuzPJBj2iTsLo=";
 
   mypy-boto3-events =
-    buildMypyBoto3Package "events" "1.43.102"
-      "sha256-xjd6jWazpe3MV6vEOtP6OFFHhsDtyOy98i9PQ3zoxNw=";
+    buildMypyBoto3Package "events" "1.44.0"
+      "sha256-nugl94CG6zVWyZ/wQVzlv3oj5ARjq7gCvyEhEnSnON4=";
 
   mypy-boto3-evidently =
     buildMypyBoto3Package "evidently" "1.42.35"
