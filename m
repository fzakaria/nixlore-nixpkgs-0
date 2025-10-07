From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python312Packages.mypy-boto3-quicksight: 1.40.42 -> 1.40.46
Date: Tue, 07 Oct 2025 07:13:59 +0000
Message-ID: <449388.patch.1a04455d8320@nixpkgs.nixlore.dev>
In-Reply-To: <449388@nixpkgs.nixlore.dev>
References: <449388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449388/commits/1a04455d8320c5d6396df221a5865f699341e931
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 3cabd4449ea2..8d6a74e222b5 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1073,8 +1073,8 @@ in
       "sha256-g5Mh+Uz/YrF4v7GV3kPUarzTr0miTUioaMaxwYUX4p0=";
 
   mypy-boto3-quicksight =
-    buildMypyBoto3Package "quicksight" "1.40.42"
-      "sha256-N2azeTi2ixXGbVbeYYFly4/Mui56T6DlLKnZRD0Kp14=";
+    buildMypyBoto3Package "quicksight" "1.40.46"
+      "sha256-Hx/CzF02rKQeNgZIz0A/TT4+H+BEP4DXTGE2FuAHZcw=";
 
   mypy-boto3-ram =
     buildMypyBoto3Package "ram" "1.40.18"
