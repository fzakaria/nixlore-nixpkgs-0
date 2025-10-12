From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ranger: 1.9.3-unstable-2025-09-10 -> 1.9.3-unstable-2025-10-12
Date: Sun, 12 Oct 2025 15:13:04 +0000
Message-ID: <451371.patch.3ad29d6dbb86@nixpkgs.nixlore.dev>
In-Reply-To: <451371@nixpkgs.nixlore.dev>
References: <451371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451371/commits/3ad29d6dbb86490ff44f10262f6b7d2a069d74dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ranger/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/ranger/package.nix b/pkgs/by-name/ra/ranger/package.nix
index 27753b1419b7..b05e99b77df0 100644
--- a/pkgs/by-name/ra/ranger/package.nix
+++ b/pkgs/by-name/ra/ranger/package.nix
@@ -17,14 +17,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "ranger";
-  version = "1.9.3-unstable-2025-09-10";
+  version = "1.9.3-unstable-2025-10-12";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "ranger";
     repo = "ranger";
-    rev = "3f7a3546e59d52e5de5bbb13b9d9968bfaf6b659";
-    hash = "sha256-a+bfOE0/TfYvyxKjPXo5Q2WKSmfPaM+YJdggjcWFv5I=";
+    rev = "6d5e0d8dc4cc5ddf53211e19f48c5b5e9ee47b18";
+    hash = "sha256-gGJPa2k90BF28EB5cPnY0yn0YblJkhn105V2JQQv+xA=";
   };
 
   LC_ALL = "en_US.UTF-8";
