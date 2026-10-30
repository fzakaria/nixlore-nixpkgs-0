From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.airtouch5py: 0.5.0 -> 0.5.1
Date: Fri, 30 Oct 2026 11:37:55 +0000
Message-ID: <580945.patch.7652b15df6cb@nixpkgs.nixlore.dev>
In-Reply-To: <580945@nixpkgs.nixlore.dev>
References: <580945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580945/commits/7652b15df6cbb62572a39fbc7533d0a123ffbed3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/danzel/airtouch5py/compare/0.5.0...0.5.1

Changelog: https://github.com/danzel/airtouch5py/releases/tag/0.5.1
---
 pkgs/development/python-modules/airtouch5py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/airtouch5py/default.nix b/pkgs/development/python-modules/airtouch5py/default.nix
index b073f8f67377..919e5c0d214b 100644
--- a/pkgs/development/python-modules/airtouch5py/default.nix
+++ b/pkgs/development/python-modules/airtouch5py/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "airtouch5py";
-  version = "0.5.0";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "danzel";
     repo = "airtouch5py";
     tag = version;
-    hash = "sha256-genoMa9L6jMBDmC3Bq621hmAZMkjwjeKcZfdog2hQVY=";
+    hash = "sha256-3L+cz59wwd1RDmh6ePeatcaaUY8hJYH13knB7he1CFk=";
   };
 
   build-system = [ poetry-core ];
