From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.btest: 1.1 -> 1.2
Date: Sun, 24 Aug 2025 02:15:00 +0000
Message-ID: <436337.patch.f4cece247d4c@nixpkgs.nixlore.dev>
In-Reply-To: <436337@nixpkgs.nixlore.dev>
References: <436337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436337/commits/f4cece247d4c0934dd0afb6354f1123c50c34906
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/btest/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/btest/default.nix b/pkgs/development/python-modules/btest/default.nix
index bf75503ca6f4..2fcdc6ff4549 100644
--- a/pkgs/development/python-modules/btest/default.nix
+++ b/pkgs/development/python-modules/btest/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "btest";
-  version = "1.1";
+  version = "1.2";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "zeek";
     repo = "btest";
     tag = "v${version}";
-    hash = "sha256-D01hAKcE52eKJRUh1/x5DGxRQpWgA2J0nutshpKrtRU=";
+    hash = "sha256-c+iWzqq0RiRkZlRYjUCXIaFqgnyFdbMAWDNrVYZUvgw=";
   };
 
   # No tests available and no module to import
