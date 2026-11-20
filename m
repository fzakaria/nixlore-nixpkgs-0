From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/31] python3Packages.mypy-boto3-ce: 1.44.0 -> 1.44.7
Date: Fri, 20 Nov 2026 14:04:02 +0000
Message-ID: <590871.patch.1b9e4534174a@nixpkgs.nixlore.dev>
In-Reply-To: <590871@nixpkgs.nixlore.dev>
References: <590871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590871/commits/1b9e4534174a0d21baba46ed613dc3429cda8e8e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index e3f1a546f94e..3c3056fcaad4 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -179,8 +179,8 @@ in
       "sha256-Kki3EhUWb/k7TgciMzVC4i56srCL51GFV9BlRhVewLY=";
 
   mypy-boto3-ce =
-    buildMypyBoto3Package "ce" "1.44.0"
-      "sha256-XY/OHJKZZvODm8M2TbXAtBQzMase0QORFSmndUVXP9A=";
+    buildMypyBoto3Package "ce" "1.44.7"
+      "sha256-GUUkSbTiPMkxFMZXPj8riB9ivnJijTaqyOyyzlOjEjc=";
 
   mypy-boto3-chime =
     buildMypyBoto3Package "chime" "1.44.0"
