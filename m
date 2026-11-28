From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.myuplink: 0.7.0 -> 0.8.0
Date: Sat, 28 Nov 2026 09:04:23 +0000
Message-ID: <594510.patch.f430be3ad167@nixpkgs.nixlore.dev>
In-Reply-To: <594510@nixpkgs.nixlore.dev>
References: <594510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594510/commits/f430be3ad167bf8cdc5462da99c72b99cc8c2a63
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/myuplink/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/myuplink/default.nix b/pkgs/development/python-modules/myuplink/default.nix
index 09b61b485fae..dd5a77c22d04 100644
--- a/pkgs/development/python-modules/myuplink/default.nix
+++ b/pkgs/development/python-modules/myuplink/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "myuplink";
-  version = "0.7.0";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pajzo";
     repo = "myuplink";
     tag = version;
-    hash = "sha256-r06aap8FiRslRRgKKSH7vNzpoVn6rX8ZR0oQ0D68xDo=";
+    hash = "sha256-/9gKaNvb8U15hGo1sar13dnJOgxQ2/Zd+uMcQnG2uC8=";
   };
 
   postPatch = ''
