From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.colormath: 3.0.0-unstable-2021-04-17 -> 3.0.0
Date: Sat, 23 Aug 2025 16:53:53 +0000
Message-ID: <436239.patch.a88d98aedb88@nixpkgs.nixlore.dev>
In-Reply-To: <436239@nixpkgs.nixlore.dev>
References: <436239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436239/commits/a88d98aedb883900ad93592d96e0b2a97158be5a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/colormath/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/colormath/default.nix b/pkgs/development/python-modules/colormath/default.nix
index b423ea754c56..46468cc7a96c 100644
--- a/pkgs/development/python-modules/colormath/default.nix
+++ b/pkgs/development/python-modules/colormath/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   # Switch to unstable which fixes an deprecation issue with newer numpy
   # versions, should be included in versions > 3.0
   # https://github.com/gtaylor/python-colormath/issues/104
-  version = "3.0.0-unstable-2021-04-17";
+  version = "3.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
