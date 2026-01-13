From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kotsu: 0.3.3 -> 0.4.0
Date: Tue, 13 Jan 2026 08:06:42 +0000
Message-ID: <479609.patch.c7f8ec9f3310@nixpkgs.nixlore.dev>
In-Reply-To: <479609@nixpkgs.nixlore.dev>
References: <479609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479609/commits/c7f8ec9f33103ca8a8ebbcd7ba4ecd1f5a4278f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kotsu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kotsu/default.nix b/pkgs/development/python-modules/kotsu/default.nix
index 4ed9b51a2879..33a0a8ee1bfe 100644
--- a/pkgs/development/python-modules/kotsu/default.nix
+++ b/pkgs/development/python-modules/kotsu/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "kotsu";
-  version = "0.3.3";
+  version = "0.4.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "datavaluepeople";
     repo = "kotsu";
     rev = "v${version}";
-    hash = "sha256-V5OkgiLUTRNbNt6m94+aYUZd9Nw+/60LfhrqqdFhiUw=";
+    hash = "sha256-7bRrHowRKq3xiBiAkfS4ZL9PXHIUmZc99q9pHex9BLg=";
   };
 
   propagatedBuildInputs = [
