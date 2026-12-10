From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.garminconnect: 0.3.21 -> 0.3.22
Date: Thu, 10 Dec 2026 08:00:24 +0000
Message-ID: <600216.patch.81fc485d8b56@nixpkgs.nixlore.dev>
In-Reply-To: <600216@nixpkgs.nixlore.dev>
References: <600216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600216/commits/81fc485d8b562b5bce776eb2f06ec767db412344
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cyberjunky/python-garminconnect/compare/0.3.21...0.3.22

Changelog: https://github.com/cyberjunky/python-garminconnect/releases/tag/0.3.22
---
 pkgs/development/python-modules/garminconnect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/garminconnect/default.nix b/pkgs/development/python-modules/garminconnect/default.nix
index fc151e531926..f13946070e11 100644
--- a/pkgs/development/python-modules/garminconnect/default.nix
+++ b/pkgs/development/python-modules/garminconnect/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "garminconnect";
-  version = "0.3.21";
+  version = "0.3.22";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cyberjunky";
     repo = "python-garminconnect";
     tag = finalAttrs.version;
-    hash = "sha256-dNmXfKAXOuAIdtfVPubN8mbULmzPGuDYwatPmbulgTg=";
+    hash = "sha256-IWWs7RZ/svSIXi/aRRwrNZxbqVFq6NS1e//s55DZxZU=";
   };
 
   build-system = [ pdm-backend ];
