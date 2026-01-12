From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vallox-websocket-api: 5.4.0 -> 6.0.0
Date: Mon, 12 Jan 2026 16:13:17 +0000
Message-ID: <479407.patch.48bd01754a38@nixpkgs.nixlore.dev>
In-Reply-To: <479407@nixpkgs.nixlore.dev>
References: <479407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479407/commits/48bd01754a3825c6485ab1880e6fa63d7f84a6df
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/yozik04/vallox_websocket_api/compare/5.4.0...6.0.0

Changelog: https://github.com/yozik04/vallox_websocket_api/releases/tag/6.0.0
---
 .../python-modules/vallox-websocket-api/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vallox-websocket-api/default.nix b/pkgs/development/python-modules/vallox-websocket-api/default.nix
index 82f2110a9042..88de8b8c9e52 100644
--- a/pkgs/development/python-modules/vallox-websocket-api/default.nix
+++ b/pkgs/development/python-modules/vallox-websocket-api/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "vallox-websocket-api";
-  version = "5.4.0";
+  version = "6.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "yozik04";
     repo = "vallox_websocket_api";
     tag = version;
-    hash = "sha256-L9duL8XfDUxHgJxVbG7PPPRJRzVEckxqbB+1vX0GalU=";
+    hash = "sha256-i4KUXvDz6FCdQguZtpNybyIPC/gn+O3SAYWh2CIbAeI=";
   };
 
   build-system = [
