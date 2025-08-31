From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-libnuma: 1.2 -> 1.0
Date: Sun, 31 Aug 2025 14:08:25 +0000
Message-ID: <438918.patch.2e86c8cee9dc@nixpkgs.nixlore.dev>
In-Reply-To: <438918@nixpkgs.nixlore.dev>
References: <438918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438918/commits/2e86c8cee9dc221f813030f9fda8ec974048a375
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-libnuma/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/py-libnuma/default.nix b/pkgs/development/python-modules/py-libnuma/default.nix
index 21e2d05547e0..5ad5cc14d320 100644
--- a/pkgs/development/python-modules/py-libnuma/default.nix
+++ b/pkgs/development/python-modules/py-libnuma/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "py-libnuma";
-  version = "1.2";
+  version = "1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
