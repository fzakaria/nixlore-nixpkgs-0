From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aerosmart-modbus: 0.3.5 -> 0.3.10
Date: Mon, 07 Dec 2026 22:08:51 +0000
Message-ID: <598973.patch.b7e89d9f23b6@nixpkgs.nixlore.dev>
In-Reply-To: <598973@nixpkgs.nixlore.dev>
References: <598973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598973/commits/b7e89d9f23b6d8e2d3b5a66c297a9bceb0aaf58e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aerosmart-modbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aerosmart-modbus/default.nix b/pkgs/development/python-modules/aerosmart-modbus/default.nix
index 4f1be8e5956d..b7c3cafa2e42 100644
--- a/pkgs/development/python-modules/aerosmart-modbus/default.nix
+++ b/pkgs/development/python-modules/aerosmart-modbus/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aerosmart-modbus";
-  version = "0.3.5";
+  version = "0.3.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kayloehmann";
     repo = "aerosmart-modbus";
     tag = finalAttrs.version;
-    hash = "sha256-LSBkEnH22llPmUO7UNrAFdoLDNmivneRd1SpvfQAFzU=";
+    hash = "sha256-FrXLdVZZjMilmLllh+jWMrTG2ZZ+n4fyhDqMvMDfjbQ=";
   };
 
   nativeBuildInputs = [
