From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] python312Packages.mypy-boto3-sesv2: 1.42.8 -> 1.42.13
Date: Sun, 21 Dec 2025 20:54:33 +0000
Message-ID: <473081.patch.2ce8222edafe@nixpkgs.nixlore.dev>
In-Reply-To: <473081@nixpkgs.nixlore.dev>
References: <473081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473081/commits/2ce8222edafe7b46e0fec627ff6a4c333e5da175
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index e5bee6b519bd..a4ab0af41838 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1253,8 +1253,8 @@ in
       "sha256-gGSjHXCQf4jHTYaJQWRRQfdpr82gGklxWeWBrLx5/Is=";
 
   mypy-boto3-sesv2 =
-    buildMypyBoto3Package "sesv2" "1.42.8"
-      "sha256-3L4AXvGfYGQtLcK0iq50T0b4r8pppnRK+ahmaN2YyBo=";
+    buildMypyBoto3Package "sesv2" "1.42.13"
+      "sha256-NYkCDx1U7URYhRws0bM5/E8eSdWpBKZgydeLEKlBaqI=";
 
   mypy-boto3-shield =
     buildMypyBoto3Package "shield" "1.42.3"
