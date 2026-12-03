From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.arabic-reshaper: 3.0.1 -> 3.1.0
Date: Thu, 03 Dec 2026 23:02:41 +0000
Message-ID: <597248.patch.8e09688fdbe1@nixpkgs.nixlore.dev>
In-Reply-To: <597248@nixpkgs.nixlore.dev>
References: <597248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597248/commits/8e09688fdbe13be3a73c88ddd6404cf21814ae0d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mpcabd/python-arabic-reshaper/releases/tag/v3.1.0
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
