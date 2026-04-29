From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toot: 0.51.1 -> 0.52.1
Date: Wed, 29 Apr 2026 20:43:45 +0000
Message-ID: <514850.patch.96bbcf8076e2@nixpkgs.nixlore.dev>
In-Reply-To: <514850@nixpkgs.nixlore.dev>
References: <514850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514850/commits/96bbcf8076e2d671d5e1be2d225936e932c1ed81
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ihabunek/toot/compare/0.51.1...0.52.1
Changelogs:
> https://github.com/ihabunek/toot/releases/tag/0.52.1
> https://github.com/ihabunek/toot/releases/tag/0.52.0
---
 pkgs/by-name/to/toot/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/toot/package.nix b/pkgs/by-name/to/toot/package.nix
index 344f3032cbd8..ff28fab52d3b 100644
--- a/pkgs/by-name/to/toot/package.nix
+++ b/pkgs/by-name/to/toot/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "toot";
-  version = "0.51.1";
+  version = "0.52.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ihabunek";
     repo = "toot";
     tag = finalAttrs.version;
-    hash = "sha256-PZMh11MeJaKipt3E1reZQdL8+qz7gY/8bKleRPjshzI=";
+    hash = "sha256-lsX/34bdnAFWn/MNrQjrPIgkbgFusLvuK54Wc6N8bJU=";
   };
 
   nativeCheckInputs = with python3Packages; [ pytest ];
@@ -34,6 +34,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     click
     pillow
     term-image
+    pysocks
   ];
 
   checkPhase = ''
