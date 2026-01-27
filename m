From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cli-helpers: 2.7.0 -> 2.9.0
Date: Tue, 27 Jan 2026 12:36:20 +0000
Message-ID: <484376.patch.a2ed3320e0de@nixpkgs.nixlore.dev>
In-Reply-To: <484376@nixpkgs.nixlore.dev>
References: <484376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484376/commits/a2ed3320e0dec38692ff24e15b491d3bcaaefed1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cli-helpers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cli-helpers/default.nix b/pkgs/development/python-modules/cli-helpers/default.nix
index 4b2823e950ec..a4ab5b29051e 100644
--- a/pkgs/development/python-modules/cli-helpers/default.nix
+++ b/pkgs/development/python-modules/cli-helpers/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "cli-helpers";
-  version = "2.7.0";
+  version = "2.9.0";
   format = "setuptools";
 
   src = fetchPypi {
     pname = "cli_helpers";
     inherit version;
-    hash = "sha256-YtEXENvrwvxGAAPeEhVogyXYY2hZBW1oizhBm9QEi8A=";
+    hash = "sha256-qYh0XsQx3a5wf3ON0NE4kLdKAKKqBCjqzX/B4Dsgahc=";
   };
 
   propagatedBuildInputs = [
