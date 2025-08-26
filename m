From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.amqtt: unstable-2022-05-29 -> 0.11.3
Date: Tue, 26 Aug 2025 22:29:46 +0000
Message-ID: <437313.patch.756a39daac89@nixpkgs.nixlore.dev>
In-Reply-To: <437313@nixpkgs.nixlore.dev>
References: <437313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437313/commits/756a39daac897b9d2e472ff7cc58cb0b15ce6535
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/amqtt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/amqtt/default.nix b/pkgs/development/python-modules/amqtt/default.nix
index fb4c667edb7f..4b3db02c6965 100644
--- a/pkgs/development/python-modules/amqtt/default.nix
+++ b/pkgs/development/python-modules/amqtt/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage {
   pname = "amqtt";
-  version = "unstable-2022-05-29";
+  version = "0.11.3";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
