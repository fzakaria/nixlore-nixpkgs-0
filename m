From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffoscope: 333 -> 334
Date: Sat, 17 Oct 2026 03:09:42 +0000
Message-ID: <575102.patch.10e95310eb34@nixpkgs.nixlore.dev>
In-Reply-To: <575102@nixpkgs.nixlore.dev>
References: <575102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575102/commits/10e95310eb345b139546854c82854f8186b060a5
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://diffoscope.org/news/diffoscope-334-released/
---
 pkgs/by-name/di/diffoscope/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index 913686daadb1..aad669458bf1 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -112,12 +112,12 @@ in
 # Note: when upgrading this package, please run the list-missing-tools.sh script as described below!
 python.pkgs.buildPythonApplication rec {
   pname = "diffoscope";
-  version = "333";
+  version = "334";
   pyproject = true;
 
   src = fetchurl {
     url = "https://diffoscope.org/archive/diffoscope-${version}.tar.bz2";
-    hash = "sha256-KHjYLCd2f5DRQRhG0L97Og8b20dZUyJq4BtWShVKFos=";
+    hash = "sha256-3fBgV4f3POKeuqAsHw3zoHv7Ub9d+IL4zytEWUhmv8A=";
   };
 
   outputs = [
@@ -126,7 +126,6 @@ python.pkgs.buildPythonApplication rec {
   ];
 
   patches = [
-    ./androguard-4.1.4.patch
     ./ignore_links.patch
   ];
 
