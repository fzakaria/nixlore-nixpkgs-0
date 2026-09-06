From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fronius-modbus: 0.2.0 -> 0.4.0
Date: Sun, 06 Sep 2026 00:42:45 +0000
Message-ID: <560371.patch.b40bc1fe3969@nixpkgs.nixlore.dev>
In-Reply-To: <560371@nixpkgs.nixlore.dev>
References: <560371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560371/commits/b40bc1fe3969a7e1ccfff7f2fb88881e3eca90c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fronius-modbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fronius-modbus/default.nix b/pkgs/development/python-modules/fronius-modbus/default.nix
index c07fe56d6c1c..1f2383a05735 100644
--- a/pkgs/development/python-modules/fronius-modbus/default.nix
+++ b/pkgs/development/python-modules/fronius-modbus/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fronius-modbus";
-  version = "0.2.0";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "farmio";
     repo = "fronius-modbus";
     tag = finalAttrs.version;
-    hash = "sha256-P7zTFB3xpuJ7oEQqwd/Vbn+Kush5eVjpYPlgZO8O9vE=";
+    hash = "sha256-ZwvRHNqZB8w7WwgNJRd9XbBN8SgQgEiwfkezq783eG0=";
   };
 
   build-system = [
