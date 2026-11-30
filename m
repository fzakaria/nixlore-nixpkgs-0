From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.garminconnect: 0.3.20 -> 0.3.21
Date: Mon, 30 Nov 2026 08:58:30 +0000
Message-ID: <595470.patch.a77733f4c018@nixpkgs.nixlore.dev>
In-Reply-To: <595470@nixpkgs.nixlore.dev>
References: <595470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595470/commits/a77733f4c018e448babe8883911838ba09c1b9da
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cyberjunky/python-garminconnect/compare/0.3.20...0.3.21

Changelog: https://github.com/cyberjunky/python-garminconnect/releases/tag/0.3.21
---
 pkgs/development/python-modules/garminconnect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/garminconnect/default.nix b/pkgs/development/python-modules/garminconnect/default.nix
index c4cc9519746a..fc151e531926 100644
--- a/pkgs/development/python-modules/garminconnect/default.nix
+++ b/pkgs/development/python-modules/garminconnect/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "garminconnect";
-  version = "0.3.20";
+  version = "0.3.21";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cyberjunky";
     repo = "python-garminconnect";
     tag = finalAttrs.version;
-    hash = "sha256-3gVJTOIIGjIYqo5NvaIV/OHt0DxY16KCyokyJ9/bHiw=";
+    hash = "sha256-dNmXfKAXOuAIdtfVPubN8mbULmzPGuDYwatPmbulgTg=";
   };
 
   build-system = [ pdm-backend ];
