From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyquerylist: 0-unstable-2025-03-03 -> 0.4
Date: Fri, 24 Oct 2025 07:42:03 +0000
Message-ID: <455154.patch.85bb84a44d99@nixpkgs.nixlore.dev>
In-Reply-To: <455154@nixpkgs.nixlore.dev>
References: <455154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455154/commits/85bb84a44d99f3722ca9ed28870367329aea3f9f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyquerylist/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyquerylist/default.nix b/pkgs/development/python-modules/pyquerylist/default.nix
index af03588470e7..d092ef727d2e 100644
--- a/pkgs/development/python-modules/pyquerylist/default.nix
+++ b/pkgs/development/python-modules/pyquerylist/default.nix
@@ -13,7 +13,7 @@
 }:
 buildPythonPackage {
   pname = "pyquerylist";
-  version = "0-unstable-2025-03-03";
+  version = "0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
