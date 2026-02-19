From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oslo-serialization: 5.9.0 -> 5.9.1
Date: Thu, 19 Feb 2026 06:26:01 +0000
Message-ID: <491990.patch.fd7841f1a477@nixpkgs.nixlore.dev>
In-Reply-To: <491990@nixpkgs.nixlore.dev>
References: <491990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491990/commits/fd7841f1a477d546b2bc332e8c27520023a3aecc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/oslo-serialization/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oslo-serialization/default.nix b/pkgs/development/python-modules/oslo-serialization/default.nix
index 8c0e3b6e9009..0e98efffd062 100644
--- a/pkgs/development/python-modules/oslo-serialization/default.nix
+++ b/pkgs/development/python-modules/oslo-serialization/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage rec {
   pname = "oslo-serialization";
-  version = "5.9.0";
+  version = "5.9.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "oslo_serialization";
     inherit version;
-    hash = "sha256-XdFafy/67SXo08KV7jBdO4ZLBOSuPXBa2eYo1auKgvg=";
+    hash = "sha256-CGq3ihXzPwLmR72zyjZjJIDZTPZhzx+xGK3r3u5dS+c=";
   };
 
   build-system = [
