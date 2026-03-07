From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.schwifty: 2026.01.0 -> 2026.7.0
Date: Sat, 07 Mar 2026 06:06:07 +0000
Message-ID: <497457.patch.d34e733b4b9e@nixpkgs.nixlore.dev>
In-Reply-To: <497457@nixpkgs.nixlore.dev>
References: <497457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497457/commits/d34e733b4b9eb2b79e392b4feb7b253821cd790b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/schwifty/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/schwifty/default.nix b/pkgs/development/python-modules/schwifty/default.nix
index e33dddaca7d3..ce9f62aeb46a 100644
--- a/pkgs/development/python-modules/schwifty/default.nix
+++ b/pkgs/development/python-modules/schwifty/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage rec {
   pname = "schwifty";
-  version = "2026.01.0";
+  version = "2026.7.0";
   pyproject = true;
 
   src = fetchPypi {
