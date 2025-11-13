From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.devolo-home-control-api: 0.19.0 -> 0.19.1
Date: Thu, 13 Nov 2025 11:54:14 +0000
Message-ID: <461216.patch.c17df21a5b9e@nixpkgs.nixlore.dev>
In-Reply-To: <461216@nixpkgs.nixlore.dev>
References: <461216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461216/commits/c17df21a5b9e112c1b223a6041a43142222202c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/devolo-home-control-api/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/devolo-home-control-api/default.nix b/pkgs/development/python-modules/devolo-home-control-api/default.nix
index 292138a10e7a..3aa8d3b9ae39 100644
--- a/pkgs/development/python-modules/devolo-home-control-api/default.nix
+++ b/pkgs/development/python-modules/devolo-home-control-api/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "devolo-home-control-api";
-  version = "0.19.0";
+  version = "0.19.1";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "2Fake";
     repo = "devolo_home_control_api";
     tag = "v${version}";
-    hash = "sha256-eBJ6hdxUplc1poh7WFACWkyfReSdRSyCEoq2A6Sudgg=";
+    hash = "sha256-IvS3582CaFf+Nfbj0rHGn6OlQ04o9EBYW+7Umbc6rpg=";
   };
 
   build-system = [
