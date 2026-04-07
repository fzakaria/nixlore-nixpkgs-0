From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.netdata: 1.3.0 -> 1.4.0
Date: Tue, 07 Apr 2026 01:06:24 +0000
Message-ID: <507443.patch.ad9d9ec2f38d@nixpkgs.nixlore.dev>
In-Reply-To: <507443@nixpkgs.nixlore.dev>
References: <507443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507443/commits/ad9d9ec2f38d8faeb13dc45225ac78ee1f0aa243
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-ecosystem/python-netdata/compare/1.3.0...1.4.0

Changelog: https://github.com/home-assistant-ecosystem/python-netdata/releases/tag/1.4.0
---
 pkgs/development/python-modules/netdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/netdata/default.nix b/pkgs/development/python-modules/netdata/default.nix
index eb2c3487f2cb..d87d3559a296 100644
--- a/pkgs/development/python-modules/netdata/default.nix
+++ b/pkgs/development/python-modules/netdata/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "netdata";
-  version = "1.3.0";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-ecosystem";
     repo = "python-netdata";
     tag = version;
-    hash = "sha256-Et9T/+xonHSXjGQabgizW4pVBIYpTz0flud+vlfBNQE=";
+    hash = "sha256-rffqpvqVvCi7CKjDchgRzUWDNxsA7C37UHvbELewR0E=";
   };
 
   nativeBuildInputs = [ poetry-core ];
