From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dm-control: 1.0.50 -> 1.0.51
Date: Fri, 06 Nov 2026 17:31:14 +0000
Message-ID: <584101.patch.43f23517aee1@nixpkgs.nixlore.dev>
In-Reply-To: <584101@nixpkgs.nixlore.dev>
References: <584101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584101/commits/43f23517aee18cf3929a92d9de710a414a08a8f8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google-deepmind/dm_control/compare/1.0.50...1.0.51

Changelog: https://github.com/google-deepmind/dm_control/releases/tag/1.0.51

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/dm-control/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dm-control/default.nix b/pkgs/development/python-modules/dm-control/default.nix
index 513098bfbb9a..5c76670f96af 100644
--- a/pkgs/development/python-modules/dm-control/default.nix
+++ b/pkgs/development/python-modules/dm-control/default.nix
@@ -29,7 +29,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dm-control";
-  version = "1.0.50";
+  version = "1.0.51";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -37,7 +37,7 @@ buildPythonPackage (finalAttrs: {
     owner = "google-deepmind";
     repo = "dm_control";
     tag = finalAttrs.version;
-    hash = "sha256-4aOcOipIyh5f7atJr5t6n/51DbMW6I+xehfVuvNBxIk=";
+    hash = "sha256-3EKG+3F6eVqKN84XDybn8J8ff+PAFrIBDY9XY9fR9B4=";
   };
 
   build-system = [
