From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scons: 4.10.1 -> 4.11.1
Date: Fri, 14 Aug 2026 23:22:27 +0000
Message-ID: <552817.patch.4c7ef4ecffc4@nixpkgs.nixlore.dev>
In-Reply-To: <552817@nixpkgs.nixlore.dev>
References: <552817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552817/commits/4c7ef4ecffc40296ddda229dabebb11d9c0a4e53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scons/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scons/package.nix b/pkgs/by-name/sc/scons/package.nix
index 436c30b1f8df..3873dc6c51c4 100644
--- a/pkgs/by-name/sc/scons/package.nix
+++ b/pkgs/by-name/sc/scons/package.nix
@@ -6,13 +6,13 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "scons";
-  version = "4.10.1";
+  version = "4.11.1";
 
   src = fetchFromGitHub {
     owner = "Scons";
     repo = "scons";
     tag = version;
-    hash = "sha256-Lq6sDd6Bs9lMfTptlxdeNhOc1acP7xuLdDhIi65uqFo=";
+    hash = "sha256-ZMNSudDOPRD37QT17a/odqm0wzIh4tqg5muIcB2CxYE=";
   };
 
   pyproject = true;
