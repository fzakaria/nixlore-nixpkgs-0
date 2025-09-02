From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycdio: 2.1.1-unstable-2024-02-26 -> 2.1.1
Date: Tue, 02 Sep 2025 00:13:06 +0000
Message-ID: <439378.patch.5ccc46e338ba@nixpkgs.nixlore.dev>
In-Reply-To: <439378@nixpkgs.nixlore.dev>
References: <439378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439378/commits/5ccc46e338ba091b592b43a11665ac707fb0b7f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycdio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pycdio/default.nix b/pkgs/development/python-modules/pycdio/default.nix
index 2299cd3b9090..670acb428a9d 100644
--- a/pkgs/development/python-modules/pycdio/default.nix
+++ b/pkgs/development/python-modules/pycdio/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "pycdio";
-  version = "2.1.1-unstable-2024-02-26";
+  version = "2.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
