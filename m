From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.adafruit-io: 2.8.2 -> 3.0.0
Date: Tue, 17 Mar 2026 18:41:50 +0000
Message-ID: <500792.patch.0944c6cb06d9@nixpkgs.nixlore.dev>
In-Reply-To: <500792@nixpkgs.nixlore.dev>
References: <500792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500792/commits/0944c6cb06d924de00be699ed79619c20ae335ca
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/adafruit/Adafruit_IO_Python/compare/2.8.2...3.0.0

Changelog: https://github.com/adafruit/Adafruit_IO_Python/releases/tag/3.0.0
---
 pkgs/development/python-modules/adafruit-io/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/adafruit-io/default.nix b/pkgs/development/python-modules/adafruit-io/default.nix
index 2bbb400a48ee..9d225bc89510 100644
--- a/pkgs/development/python-modules/adafruit-io/default.nix
+++ b/pkgs/development/python-modules/adafruit-io/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "adafruit-io";
-  version = "2.8.2";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "adafruit";
     repo = "Adafruit_IO_Python";
     tag = finalAttrs.version;
-    hash = "sha256-JYQKrGg4FRzqq3wy/TqafC16rldvPEi+/xEI7XGvWM8=";
+    hash = "sha256-INi1ZJf9j8fP+DJrtQvXKWr7gjp8V7OQVOBuSMB1O/0=";
   };
 
   build-system = [
