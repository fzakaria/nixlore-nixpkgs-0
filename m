From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.polygon3: 3.0.9 -> 3.0.8
Date: Mon, 25 Aug 2025 21:13:02 +0000
Message-ID: <436890.patch.2de289e575ce@nixpkgs.nixlore.dev>
In-Reply-To: <436890@nixpkgs.nixlore.dev>
References: <436890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436890/commits/2de289e575ce3a3e6a7b44a1cc78dbe5878705b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/polygon3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/polygon3/default.nix b/pkgs/development/python-modules/polygon3/default.nix
index 80a3a5ea7256..475e8cfd1e3a 100644
--- a/pkgs/development/python-modules/polygon3/default.nix
+++ b/pkgs/development/python-modules/polygon3/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage {
   pname = "polygon3";
-  version = "3.0.9";
+  version = "3.0.8";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
