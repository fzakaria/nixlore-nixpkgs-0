From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] python3Packages.oslo-utils: add cryptography
Date: Wed, 07 Oct 2026 18:11:59 +0000
Message-ID: <571450.patch.bf7fa3387b3b@nixpkgs.nixlore.dev>
In-Reply-To: <571450@nixpkgs.nixlore.dev>
References: <571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571450/commits/bf7fa3387b3b61215b674d3d4ac82e957c40586c
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oslo-utils/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/oslo-utils/default.nix b/pkgs/development/python-modules/oslo-utils/default.nix
index 2b5b70f4b9ef..6c3d9b6740ac 100644
--- a/pkgs/development/python-modules/oslo-utils/default.nix
+++ b/pkgs/development/python-modules/oslo-utils/default.nix
@@ -8,6 +8,7 @@
   setuptools,
 
   # dependencies
+  cryptography,
   debtcollector,
   iso8601,
   netaddr,
@@ -63,6 +64,7 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    cryptography
     debtcollector
     iso8601
     netaddr
