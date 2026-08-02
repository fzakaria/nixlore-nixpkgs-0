From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hickle: 5.0.3-unstable-2026-07-25 -> 5.0.3
Date: Sun, 02 Aug 2026 04:18:47 +0000
Message-ID: <548316.patch.2e82934dff45@nixpkgs.nixlore.dev>
In-Reply-To: <548316@nixpkgs.nixlore.dev>
References: <548316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548316/commits/2e82934dff459a6f85d11c46e867371783af3d2d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hickle/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/hickle/default.nix b/pkgs/development/python-modules/hickle/default.nix
index 9a8c6412eebe..d428427e5ad6 100644
--- a/pkgs/development/python-modules/hickle/default.nix
+++ b/pkgs/development/python-modules/hickle/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "hickle";
-  version = "5.0.3-unstable-2026-07-25";
+  version = "5.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
