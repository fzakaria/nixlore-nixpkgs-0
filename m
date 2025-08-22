From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pmdsky-debug-py: 10.0.48 -> 10.2.13
Date: Fri, 22 Aug 2025 04:16:24 +0000
Message-ID: <435765.patch.a57c230f7d20@nixpkgs.nixlore.dev>
In-Reply-To: <435765@nixpkgs.nixlore.dev>
References: <435765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435765/commits/a57c230f7d2095f369da861f36ef3af2c960d4fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pmdsky-debug-py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pmdsky-debug-py/default.nix b/pkgs/development/python-modules/pmdsky-debug-py/default.nix
index 06b0c7c85b89..d29acc52ec87 100644
--- a/pkgs/development/python-modules/pmdsky-debug-py/default.nix
+++ b/pkgs/development/python-modules/pmdsky-debug-py/default.nix
@@ -8,7 +8,7 @@
 #This python library is auto-generated. It should be possible to rebuild it from upstream, but seems unnecessary
 buildPythonPackage rec {
   pname = "pmdsky-debug-py";
-  version = "10.0.48";
+  version = "10.2.13";
   pyproject = true;
   # SkyTemple specifically require this version. This is used when patching the binary,
   # and risk to be a bit problematic if using the latest version, given it doesn’t follow semver.
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "SkyTemple";
     repo = "pmdsky-debug-py";
     rev = version;
-    sha256 = "sha256-JTvLyYUwOEp1O0rtO313VIT6AYOqXWVFUleTrb6BN6Q=";
+    sha256 = "sha256-qNvvGzje5ZaHmtfkMV2j8/zooX5+oyJ0I3KlbF6EuhU=";
   };
 
   prePatch = "cd src";
