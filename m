From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kestra: 2.0.0 -> 1.3.0
Date: Mon, 02 Nov 2026 12:58:45 +0000
Message-ID: <582222.patch.3bdcabe7d892@nixpkgs.nixlore.dev>
In-Reply-To: <582222@nixpkgs.nixlore.dev>
References: <582222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582222/commits/3bdcabe7d892a5f0e57ad16451f8387d3907c962
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kestra/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/kestra/default.nix b/pkgs/development/python-modules/kestra/default.nix
index eca72800cac0..1b1d3e3ed871 100644
--- a/pkgs/development/python-modules/kestra/default.nix
+++ b/pkgs/development/python-modules/kestra/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "kestra";
-  version = "2.0.0";
+  version = "1.3.0";
   pyproject = true;
   __structuredAttrs = true;
 
