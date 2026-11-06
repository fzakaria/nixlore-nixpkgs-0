From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] python3Packages.eurotronic-cometblue-ha: 1.4.0 -> 2.0.0
Date: Fri, 06 Nov 2026 01:24:38 +0000
Message-ID: <583840.patch.dbbe5636388c@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/dbbe5636388c6c0f1fd6fc477b746b520dff68f3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rikroe/eurotronic-cometblue/compare/v1.4.0...v2.0.0

Changelog: https://github.com/rikroe/eurotronic-cometblue/releases/tag/v2.0.0
---
 .../python-modules/eurotronic-cometblue-ha/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/eurotronic-cometblue-ha/default.nix b/pkgs/development/python-modules/eurotronic-cometblue-ha/default.nix
index ad6b99a36788..243c88a5c96f 100644
--- a/pkgs/development/python-modules/eurotronic-cometblue-ha/default.nix
+++ b/pkgs/development/python-modules/eurotronic-cometblue-ha/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "eurotronic-cometblue-ha";
-  version = "1.4.0";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rikroe";
     repo = "eurotronic-cometblue";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j3UuN0Cmb2mOo3QGqy0wu19+vRyMahclXKyka2Vy10w=";
+    hash = "sha256-9tWrogfv6veRRokrOs017yDnmVoAb5mt5M9yY6QJhrc=";
   };
 
   build-system = [ pdm-backend ];
