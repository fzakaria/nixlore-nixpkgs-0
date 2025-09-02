From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyrad: 2.4-unstable-2024-07-24 -> 2.4
Date: Tue, 02 Sep 2025 06:37:50 +0000
Message-ID: <439436.patch.64d65de4ab0e@nixpkgs.nixlore.dev>
In-Reply-To: <439436@nixpkgs.nixlore.dev>
References: <439436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439436/commits/64d65de4ab0e1be9d30c6f05fa91461c9d000dce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyrad/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyrad/default.nix b/pkgs/development/python-modules/pyrad/default.nix
index ec16ae14fcd2..508544dd89fb 100644
--- a/pkgs/development/python-modules/pyrad/default.nix
+++ b/pkgs/development/python-modules/pyrad/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage {
   pname = "pyrad";
-  version = "2.4-unstable-2024-07-24";
+  version = "2.4";
   pyproject = true;
 
   src = fetchFromGitHub {
