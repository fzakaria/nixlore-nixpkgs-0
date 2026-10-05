From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.victron-mqtt: 2026.10.3 -> 2026.11.5
Date: Mon, 05 Oct 2026 16:54:37 +0000
Message-ID: <570568.patch.e4a5ba649190@nixpkgs.nixlore.dev>
In-Reply-To: <570568@nixpkgs.nixlore.dev>
References: <570568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570568/commits/e4a5ba649190f23a7107d87a44d22929533aa9aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/victron-mqtt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/victron-mqtt/default.nix b/pkgs/development/python-modules/victron-mqtt/default.nix
index af3bd2a89df8..32b77797e0a5 100644
--- a/pkgs/development/python-modules/victron-mqtt/default.nix
+++ b/pkgs/development/python-modules/victron-mqtt/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "victron-mqtt";
-  version = "2026.10.3";
+  version = "2026.11.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tomer-w";
     repo = "victron_mqtt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SMCpBlGdQmXe0aeJm4t9iXx0t/pvgJhxnQhDYRoScag=";
+    hash = "sha256-mi+f+nlD7VwGfcri8Qwg6WG6dn9Axq0QJUk4g3v22+o=";
   };
 
   build-system = [
