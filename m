From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-kasa: 0.10.2 -> 0.11.0.1
Date: Sat, 10 Oct 2026 10:08:20 +0000
Message-ID: <572438.patch.db745f31788b@nixpkgs.nixlore.dev>
In-Reply-To: <572438@nixpkgs.nixlore.dev>
References: <572438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572438/commits/db745f31788bdff46c9c64f2bc778cf189cdd3db
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-kasa/python-kasa/compare/0.10.2...0.11.0.1

Changelog: https://github.com/python-kasa/python-kasa/blob/0.11.0.1/CHANGELOG.md
---
 pkgs/development/python-modules/python-kasa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-kasa/default.nix b/pkgs/development/python-modules/python-kasa/default.nix
index 368c0f08b87a..d1e8b2bd8df7 100644
--- a/pkgs/development/python-modules/python-kasa/default.nix
+++ b/pkgs/development/python-modules/python-kasa/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "python-kasa";
-  version = "0.10.2";
+  version = "0.11.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-kasa";
     repo = "python-kasa";
     tag = version;
-    hash = "sha256-OIkqNGTnIPoHYrE5NhAxSsRCTyMGvNADvIg28EuKsEw=";
+    hash = "sha256-MrAfYXvLenj5ntJro+vEktZbOB2MnwLQyRGyU+RmYXM=";
   };
 
   build-system = [ hatchling ];
