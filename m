From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.schwifty: 2026.07.0 -> 2026.7.1
Date: Mon, 13 Jul 2026 23:32:42 +0000
Message-ID: <541629.patch.c5392e29517b@nixpkgs.nixlore.dev>
In-Reply-To: <541629@nixpkgs.nixlore.dev>
References: <541629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541629/commits/c5392e29517b186dc7d1a6d10a585b6acd53fcca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/schwifty/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/schwifty/default.nix b/pkgs/development/python-modules/schwifty/default.nix
index 5c5c30a5e89a..ddc8afc9be14 100644
--- a/pkgs/development/python-modules/schwifty/default.nix
+++ b/pkgs/development/python-modules/schwifty/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage rec {
   pname = "schwifty";
-  version = "2026.07.0";
+  version = "2026.7.1";
   pyproject = true;
 
   src = fetchPypi {
