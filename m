From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pyotgw: 2.2.2 -> 2.2.3
Date: Fri, 30 Jan 2026 20:25:16 +0000
Message-ID: <485459.patch.50acbb06c06c@nixpkgs.nixlore.dev>
In-Reply-To: <485459@nixpkgs.nixlore.dev>
References: <485459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485459/commits/50acbb06c06c79b0a0f76c7b18fd06a922ddf7d1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mvn23/pyotgw/compare/2.2.2...2.2.3

Changelog: https://github.com/mvn23/pyotgw/blob/2.2.3/CHANGELOG.md
---
 pkgs/development/python-modules/pyotgw/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyotgw/default.nix b/pkgs/development/python-modules/pyotgw/default.nix
index 75da8f07a351..5debbfdbc3db 100644
--- a/pkgs/development/python-modules/pyotgw/default.nix
+++ b/pkgs/development/python-modules/pyotgw/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pyotgw";
-  version = "2.2.2";
+  version = "2.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mvn23";
     repo = "pyotgw";
     tag = version;
-    hash = "sha256-BQgRWXBSmB9AzpPeTJP7motJeKF2G0tyqJpbwIwnxwk=";
+    hash = "sha256-0F+UBIPk+A9z0YJtLVlJAqzMre8GZAio720SCi2dorE=";
   };
 
   build-system = [ setuptools ];
