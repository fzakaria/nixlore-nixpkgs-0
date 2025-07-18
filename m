From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/44] python312Packages.mypy-boto3-events: 1.39.0 -> 1.39.5
Date: Fri, 18 Jul 2025 18:56:24 +0000
Message-ID: <426460.patch.6ee4fd42ce94@nixpkgs.nixlore.dev>
In-Reply-To: <426460@nixpkgs.nixlore.dev>
References: <426460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426460/commits/6ee4fd42ce94ad0d912f781047569144373518f5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index fd21a6cbda5d..ebc43e2c070e 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -418,7 +418,7 @@ in rec {
     "sha256-L9PLp2dTy5d0mhFixgtPDPzxEpnE3Rj/hjyFzYxaFQ0=";
 
   mypy-boto3-events = buildMypyBoto3Package "events" "1.39.0"
-    "sha256-79UvqAA/7ksixC6uMn51PiJiw4IRmT2WmjVylFvkbrw=";
+    "sha256-5XQBOogN/H4YPutyTu+bVTFmd2m1AsWjUa4/CxwSzKc=";
 
   mypy-boto3-evidently = buildMypyBoto3Package "evidently" "1.39.0"
     "sha256-/9wyMPLM8T5ZXJ2/KB7uriJUmcyBbRgMczfIzVgSYa0=";
