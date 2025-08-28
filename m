From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oyaml: unstable-2021-12-03 -> 1.1
Date: Thu, 28 Aug 2025 16:05:51 +0000
Message-ID: <437962.patch.773b675fc163@nixpkgs.nixlore.dev>
In-Reply-To: <437962@nixpkgs.nixlore.dev>
References: <437962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437962/commits/773b675fc1630502e9e6230c2fc6340203920a54
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oyaml/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/oyaml/default.nix b/pkgs/development/python-modules/oyaml/default.nix
index a52d9012919a..f22845582902 100644
--- a/pkgs/development/python-modules/oyaml/default.nix
+++ b/pkgs/development/python-modules/oyaml/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage {
   pname = "oyaml";
-  version = "unstable-2021-12-03";
+  version = "1.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
