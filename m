From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.signify: 0.7.1 -> 0.8.1
Date: Sat, 23 Aug 2025 23:04:18 +0000
Message-ID: <436309.patch.31c7ff05eed8@nixpkgs.nixlore.dev>
In-Reply-To: <436309@nixpkgs.nixlore.dev>
References: <436309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436309/commits/31c7ff05eed8e6ab04ba6d64fb67d02f6ad3e389
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/signify/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/signify/default.nix b/pkgs/development/python-modules/signify/default.nix
index 5d8111a9f311..57b60a4efbc2 100644
--- a/pkgs/development/python-modules/signify/default.nix
+++ b/pkgs/development/python-modules/signify/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "signify";
-  version = "0.7.1";
+  version = "0.8.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "ralphje";
     repo = "signify";
     tag = "v${version}";
-    hash = "sha256-yQCb7vNbz+ZGftqlEUUh6UUuxwv5+zhvBJmUn1eNgqM=";
+    hash = "sha256-kEQPoCNO3jGucnqYKRKOivaBtHHX4SMW9KALBMqqqVo=";
   };
 
   build-system = [ setuptools ];
