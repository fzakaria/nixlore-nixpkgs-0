From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] python312Packages.mypy-boto3-health: 1.42.3 -> 1.42.10
Date: Tue, 16 Dec 2025 09:44:26 +0000
Message-ID: <471305.patch.9609b1a8dfac@nixpkgs.nixlore.dev>
In-Reply-To: <471305@nixpkgs.nixlore.dev>
References: <471305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471305/commits/9609b1a8dfac050205298d15de79cbda8a9d718f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 339360214a24..0705e4d2dde0 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -597,8 +597,8 @@ in
       "sha256-Wt++1dfId2tV74JssQK0iNv8jgyEfc1i0y5rUgtPecM=";
 
   mypy-boto3-health =
-    buildMypyBoto3Package "health" "1.42.3"
-      "sha256-sK6S4e6Bbvz9sjjxiTUGYS8uS+G/PRVVLGP8X+/c1HY=";
+    buildMypyBoto3Package "health" "1.42.10"
+      "sha256-4dxV8ztTpIHOx0SYIc0IZCMsThugUkobRYzjgkP5TnE=";
 
   mypy-boto3-healthlake =
     buildMypyBoto3Package "healthlake" "1.42.3"
