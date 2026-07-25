From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.backtesting: 0.6.5 -> 0.6.6
Date: Sat, 25 Jul 2026 09:06:50 +0000
Message-ID: <545541.patch.d392a3f9cfc7@nixpkgs.nixlore.dev>
In-Reply-To: <545541@nixpkgs.nixlore.dev>
References: <545541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545541/commits/d392a3f9cfc76dc5f195b7384161870b0653c13a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/backtesting/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/backtesting/default.nix b/pkgs/development/python-modules/backtesting/default.nix
index 3a14296d4fd2..389769c72ae0 100644
--- a/pkgs/development/python-modules/backtesting/default.nix
+++ b/pkgs/development/python-modules/backtesting/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage rec {
   pname = "backtesting";
-  version = "0.6.5";
+  version = "0.6.6";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-c4od7ij8U98u2jXqLy0aHDfdugHfFCI/yeh9gKHvvC4=";
+    hash = "sha256-hErxHJYfoPR7/dsEtEhBb5OwK3Mfqt+j34uYpECB/Qs=";
   };
 
   postPatch = ''
