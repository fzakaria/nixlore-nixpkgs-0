From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.urllib3-future: 2.25.905 -> 2.25.906
Date: Mon, 09 Nov 2026 19:22:13 +0000
Message-ID: <585654.patch.2d68548fe2a3@nixpkgs.nixlore.dev>
In-Reply-To: <585654@nixpkgs.nixlore.dev>
References: <585654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585654/commits/2d68548fe2a3e3572a54f2fd5dc491560d5d22dd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jawah/urllib3.future/compare/2.25.905...2.25.906

Changelog: https://github.com/jawah/urllib3.future/blob/2.25.906/CHANGES.rst
---
 pkgs/development/python-modules/urllib3-future/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/urllib3-future/default.nix b/pkgs/development/python-modules/urllib3-future/default.nix
index 51f8059514b7..167feda8e316 100644
--- a/pkgs/development/python-modules/urllib3-future/default.nix
+++ b/pkgs/development/python-modules/urllib3-future/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "urllib3-future";
-  version = "2.25.905";
+  version = "2.25.906";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jawah";
     repo = "urllib3.future";
     tag = finalAttrs.version;
-    hash = "sha256-ssYn3U4p0iGAdhP7axjYjc37dH619PqN8UbHE9sL1AA=";
+    hash = "sha256-5P5e2emuBkJXXwddDx9Yt5VpixqJlDnLnv7u0vq/HzY=";
   };
 
   postPatch = ''
