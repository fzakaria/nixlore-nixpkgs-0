From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.surt: 0.3.1 -> 0.3.0
Date: Fri, 12 Sep 2025 02:23:48 +0000
Message-ID: <442256.patch.1d34223fe41b@nixpkgs.nixlore.dev>
In-Reply-To: <442256@nixpkgs.nixlore.dev>
References: <442256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442256/commits/1d34223fe41b0a6c45a6194b127e28da2916dda1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/surt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/surt/default.nix b/pkgs/development/python-modules/surt/default.nix
index 57b89aa0795e..4706f987d33c 100644
--- a/pkgs/development/python-modules/surt/default.nix
+++ b/pkgs/development/python-modules/surt/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage {
   pname = "surt";
-  version = "0.3.1";
+  version = "0.3.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
