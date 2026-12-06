From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] python3Packages.arabic-reshaper: 3.0.1 -> 3.1.0
Date: Sun, 06 Dec 2026 01:23:11 +0000
Message-ID: <598159.patch.c7d35263f2d8@nixpkgs.nixlore.dev>
In-Reply-To: <598159@nixpkgs.nixlore.dev>
References: <598159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598159/commits/c7d35263f2d80d9d45706ccea5c0983d290b89ec
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mpcabd/python-arabic-reshaper/releases/tag/v3.1.0

(cherry picked from commit 8e09688fdbe13be3a73c88ddd6404cf21814ae0d)
---
 pkgs/development/python-modules/arabic-reshaper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/arabic-reshaper/default.nix b/pkgs/development/python-modules/arabic-reshaper/default.nix
index 5213f48992e5..cac8a4789ebe 100644
--- a/pkgs/development/python-modules/arabic-reshaper/default.nix
+++ b/pkgs/development/python-modules/arabic-reshaper/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "arabic-reshaper";
-  version = "3.0.1";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mpcabd";
     repo = "python-arabic-reshaper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6i/YcYod341bg9tThZRwvaFRbtU/LxCeirq0yzmMuBI=";
+    hash = "sha256-IyxhwJOpTzOHK70DaZbEcpF6r/YesZt9cJsC2J2XV7Q=";
   };
 
   build-system = [ hatchling ];
