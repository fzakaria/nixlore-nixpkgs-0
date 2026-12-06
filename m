From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.robot-descriptions: 3.3.0 -> 3.4.0
Date: Sun, 06 Dec 2026 22:05:05 +0000
Message-ID: <598484.patch.6c3690190bf8@nixpkgs.nixlore.dev>
In-Reply-To: <598484@nixpkgs.nixlore.dev>
References: <598484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598484/commits/6c3690190bf8f381e8bce152674bf29b2b59df26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/robot-descriptions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/robot-descriptions/default.nix b/pkgs/development/python-modules/robot-descriptions/default.nix
index 52e39c10a865..59549f4b5bd1 100644
--- a/pkgs/development/python-modules/robot-descriptions/default.nix
+++ b/pkgs/development/python-modules/robot-descriptions/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "robot-descriptions";
-  version = "3.3.0";
+  version = "3.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "robot-descriptions";
     repo = "robot_descriptions.py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CEEIiSzBDb+MGPi8qHbPtbhBIjkGmsqhVIjsTzsRdTk=";
+    hash = "sha256-e6rAcJgfGqS4Y9v/UjLcl47bCVDH6beS75EG9oihVdE=";
   };
 
   build-system = [
