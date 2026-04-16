From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pylitterbot: 2025.3.0 -> 2025.3.2
Date: Thu, 16 Apr 2026 15:38:49 +0000
Message-ID: <510637.patch.0313e744911d@nixpkgs.nixlore.dev>
In-Reply-To: <510637@nixpkgs.nixlore.dev>
References: <510637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510637/commits/0313e744911d1f2d4c8caa719a7080c76d60c02f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/natekspencer/pylitterbot/compare/2025.3.0...2025.3.2

Changelog: https://github.com/natekspencer/pylitterbot/releases/tag/2025.3.2
---
 pkgs/development/python-modules/pylitterbot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylitterbot/default.nix b/pkgs/development/python-modules/pylitterbot/default.nix
index dcb2be8baf26..fbf32ecb3d03 100644
--- a/pkgs/development/python-modules/pylitterbot/default.nix
+++ b/pkgs/development/python-modules/pylitterbot/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "pylitterbot";
-  version = "2025.3.0";
+  version = "2025.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "natekspencer";
     repo = "pylitterbot";
     tag = version;
-    hash = "sha256-EK2QiQMHhA69p7xnyeYE+kru0k7eL9EilkAUAN6LukU=";
+    hash = "sha256-bFJ6v27yfzMPqZijWCOlgdVS19IKIMqZcq2FjAyMnqo=";
   };
 
   build-system = [
