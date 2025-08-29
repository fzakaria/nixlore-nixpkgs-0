From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nanomsg-python: 1.0.20190114 -> 1.0
Date: Fri, 29 Aug 2025 07:55:49 +0000
Message-ID: <438159.patch.685c624a5a13@nixpkgs.nixlore.dev>
In-Reply-To: <438159@nixpkgs.nixlore.dev>
References: <438159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438159/commits/685c624a5a13b7cd079d2b68e0157edd6ebbdf65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nanomsg-python/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nanomsg-python/default.nix b/pkgs/development/python-modules/nanomsg-python/default.nix
index 1125b88c0e4e..4465e2f17c3d 100644
--- a/pkgs/development/python-modules/nanomsg-python/default.nix
+++ b/pkgs/development/python-modules/nanomsg-python/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage {
   pname = "nanomsg-python";
-  version = "1.0.20190114";
+  version = "1.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
