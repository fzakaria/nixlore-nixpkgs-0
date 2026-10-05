From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dm-control: 1.0.47 -> 1.0.48
Date: Mon, 05 Oct 2026 20:52:43 +0000
Message-ID: <570623.patch.883f19c66408@nixpkgs.nixlore.dev>
In-Reply-To: <570623@nixpkgs.nixlore.dev>
References: <570623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570623/commits/883f19c66408830150f7efcdc0d08e4195f93f2f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/google-deepmind/dm_control/compare/v1.0.47...1.0.48

Changelog: https://github.com/google-deepmind/dm_control/releases/tag/1.0.48
---
 pkgs/development/python-modules/dm-control/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dm-control/default.nix b/pkgs/development/python-modules/dm-control/default.nix
index 31c88d98140b..c54f59c7b98f 100644
--- a/pkgs/development/python-modules/dm-control/default.nix
+++ b/pkgs/development/python-modules/dm-control/default.nix
@@ -29,15 +29,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dm-control";
-  version = "1.0.47";
+  version = "1.0.48";
   pyproject = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "google-deepmind";
     repo = "dm_control";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-EncReLuIT4WClcsfi5K/KWFw9o5RLywJ15CCTlNgwXg=";
+    tag = finalAttrs.version;
+    hash = "sha256-YziB2VmUe/Isq/r1pLJcmXHIQVby3lFgr94cFpY+Zzo=";
   };
 
   build-system = [
