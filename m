From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.lsassy: 3.1.15 -> 3.1.16
Date: Tue, 24 Mar 2026 23:11:22 +0000
Message-ID: <503191.patch.a4ee2d51a0b0@nixpkgs.nixlore.dev>
In-Reply-To: <503191@nixpkgs.nixlore.dev>
References: <503191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503191/commits/a4ee2d51a0b00ebd8ea4254f579dab64138b6685
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lsassy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lsassy/default.nix b/pkgs/development/python-modules/lsassy/default.nix
index 0980f13c25fc..79492e2098e5 100644
--- a/pkgs/development/python-modules/lsassy/default.nix
+++ b/pkgs/development/python-modules/lsassy/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "lsassy";
-  version = "3.1.15";
+  version = "3.1.16";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Hackndo";
     repo = "lsassy";
     tag = "v${version}";
-    hash = "sha256-cQfyRCZv0ZTaj7Ay7zTzFnU7PQluP3VweeFof8+W70M=";
+    hash = "sha256-lPbZnoR6qWfVBSRAbTJsKpjBieidNsYgAXI3CXHEt1w=";
   };
 
   pythonRelaxDeps = [
