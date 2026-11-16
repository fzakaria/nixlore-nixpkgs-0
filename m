From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.watergate-local-api: 2026.2.2 -> 2026.3.1
Date: Mon, 16 Nov 2026 22:09:16 +0000
Message-ID: <589198.patch.1481a03f9447@nixpkgs.nixlore.dev>
In-Reply-To: <589198@nixpkgs.nixlore.dev>
References: <589198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589198/commits/1481a03f94472ff63c8b25dbe3b83c02e8727f44
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/watergate-local-api/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/watergate-local-api/default.nix b/pkgs/development/python-modules/watergate-local-api/default.nix
index 7b84369b611d..90abff06a5a5 100644
--- a/pkgs/development/python-modules/watergate-local-api/default.nix
+++ b/pkgs/development/python-modules/watergate-local-api/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "watergate-local-api";
-  version = "2026.2.2";
+  version = "2026.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "watergate-ai";
     repo = "watergate-local-api-python";
     tag = version;
-    hash = "sha256-0iAxK2l9zNiVTn1FlYSq7EY9Ak2AImeYqtslrfu8qOc=";
+    hash = "sha256-niK9lJQ7YX/HJsyurbQra3H7O8mrnjfPH7uuet/MqF8=";
   };
 
   build-system = [
