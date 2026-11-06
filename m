From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.signify: relax mscerts
Date: Fri, 06 Nov 2026 09:05:20 +0000
Message-ID: <583934.patch.9d066a7d05b4@nixpkgs.nixlore.dev>
In-Reply-To: <583934@nixpkgs.nixlore.dev>
References: <583934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583934/commits/9d066a7d05b4c8475b5edff91a0553285678fab1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/signify/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/signify/default.nix b/pkgs/development/python-modules/signify/default.nix
index c64d4f26cf84..2200165d98e8 100644
--- a/pkgs/development/python-modules/signify/default.nix
+++ b/pkgs/development/python-modules/signify/default.nix
@@ -23,6 +23,8 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-gE0j0P4BXVwntfvn7G3rHB0pnO/0RWkUDp+XWfRixLY=";
   };
 
+  pythonRelaxDeps = [ "mscerts" ];
+
   build-system = [ setuptools ];
 
   dependencies = [
