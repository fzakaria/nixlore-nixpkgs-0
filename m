From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.autologging: use SRI hash format
Date: Wed, 03 Jun 2026 15:01:35 +0000
Message-ID: <527611.patch.e292e0cfb8b2@nixpkgs.nixlore.dev>
In-Reply-To: <527611@nixpkgs.nixlore.dev>
References: <527611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527611/commits/e292e0cfb8b202a0723964d16c4ff66bca421435
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/autologging/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/autologging/default.nix b/pkgs/development/python-modules/autologging/default.nix
index daa29a4a73fb..9adf04d579c8 100644
--- a/pkgs/development/python-modules/autologging/default.nix
+++ b/pkgs/development/python-modules/autologging/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "Autologging";
     inherit (finalAttrs) version;
-    sha256 = "117659584d8aab8cf62046f682f8e57b54d958b8571c737fa8bf15c32937fbb6";
+    hash = "sha256-EXZZWE2Kq4z2IEb2gvjle1TZWLhXHHN/qL8Vwyk3+7Y=";
     extension = "zip";
   };
 
