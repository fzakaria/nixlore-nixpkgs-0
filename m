From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tmdbsimple: 2.9.2-unstable-2025-01-07 -> 2.9.1
Date: Mon, 29 Dec 2025 03:32:12 +0000
Message-ID: <474950.patch.91cee9a62209@nixpkgs.nixlore.dev>
In-Reply-To: <474950@nixpkgs.nixlore.dev>
References: <474950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474950/commits/91cee9a62209eae62607746a8e95590f9d274a33
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tmdbsimple/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tmdbsimple/default.nix b/pkgs/development/python-modules/tmdbsimple/default.nix
index d629e66ac1ce..62bc15089725 100644
--- a/pkgs/development/python-modules/tmdbsimple/default.nix
+++ b/pkgs/development/python-modules/tmdbsimple/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage {
   pname = "tmdbsimple";
-  version = "2.9.2-unstable-2025-01-07";
+  version = "2.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
