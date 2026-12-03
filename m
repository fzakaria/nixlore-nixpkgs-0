From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.mypy-boto3-ce: 1.44.7 -> 1.44.17
Date: Thu, 03 Dec 2026 07:52:17 +0000
Message-ID: <596949.patch.38ed58f01599@nixpkgs.nixlore.dev>
In-Reply-To: <596949@nixpkgs.nixlore.dev>
References: <596949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596949/commits/38ed58f01599f95e91f3f5c2d9896cdd0198e455
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 648084cc6ad9..0694e19aa485 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -179,8 +179,8 @@ in
       "sha256-ZuDvUlW7lq2xDsmo+EKK16EMimODDF+Z7pr5S9aaoy8=";
 
   mypy-boto3-ce =
-    buildMypyBoto3Package "ce" "1.44.7"
-      "sha256-GUUkSbTiPMkxFMZXPj8riB9ivnJijTaqyOyyzlOjEjc=";
+    buildMypyBoto3Package "ce" "1.44.17"
+      "sha256-5Qgocg2h8kKUjDsGnGqsx9ZfdTNTXB/Jdaw8J3x7+zQ=";
 
   mypy-boto3-chime =
     buildMypyBoto3Package "chime" "1.44.0"
