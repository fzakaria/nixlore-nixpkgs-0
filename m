From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylitterbot: 2024.2.7 -> 2025.0.0
Date: Wed, 05 Nov 2025 17:23:56 +0000
Message-ID: <458886.patch.8fdfa024e270@nixpkgs.nixlore.dev>
In-Reply-To: <458886@nixpkgs.nixlore.dev>
References: <458886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458886/commits/8fdfa024e270d54324c429cdf5bca9671c4c4603
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/natekspencer/pylitterbot/compare/v2024.2.7...v2025.0.0

Changelog: https://github.com/natekspencer/pylitterbot/releases/tag/v2025.0.0
---
 pkgs/development/python-modules/pylitterbot/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pylitterbot/default.nix b/pkgs/development/python-modules/pylitterbot/default.nix
index 918ad759c9a7..db243048c9f7 100644
--- a/pkgs/development/python-modules/pylitterbot/default.nix
+++ b/pkgs/development/python-modules/pylitterbot/default.nix
@@ -16,18 +16,16 @@
 
 buildPythonPackage rec {
   pname = "pylitterbot";
-  version = "2024.2.7";
+  version = "2025.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "natekspencer";
     repo = "pylitterbot";
     tag = "v${version}";
-    hash = "sha256-gBY9+cd0DKqzHKyB86NzfKkULjVXn3oBSHxyRhmMAno=";
+    hash = "sha256-Rr7QseViy6i13QbZVb8BxMWDsE9meG4NqT5B1Z+TZbc=";
   };
 
-  pythonRelaxDeps = [ "deepdiff" ];
-
   build-system = [
     poetry-core
     poetry-dynamic-versioning
