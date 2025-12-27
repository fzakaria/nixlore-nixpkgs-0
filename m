From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oslo-serialization: 5.8.0 -> 5.9.0
Date: Sat, 27 Dec 2025 14:25:30 +0000
Message-ID: <474561.patch.7ffc343b3f4c@nixpkgs.nixlore.dev>
In-Reply-To: <474561@nixpkgs.nixlore.dev>
References: <474561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474561/commits/7ffc343b3f4cb22aeed3470157753aacea4fe369
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/oslo-serialization/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oslo-serialization/default.nix b/pkgs/development/python-modules/oslo-serialization/default.nix
index 6ba3939f9734..8c0e3b6e9009 100644
--- a/pkgs/development/python-modules/oslo-serialization/default.nix
+++ b/pkgs/development/python-modules/oslo-serialization/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage rec {
   pname = "oslo-serialization";
-  version = "5.8.0";
+  version = "5.9.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "oslo_serialization";
     inherit version;
-    hash = "sha256-WHGmKyP5jKzVUYSClBrm0qmD4pNu1S1UOtCGhdxtI0M=";
+    hash = "sha256-XdFafy/67SXo08KV7jBdO4ZLBOSuPXBa2eYo1auKgvg=";
   };
 
   build-system = [
