From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] python3Packages.soco: 0.32.2 -> 0.32.5
Date: Thu, 03 Dec 2026 01:25:56 +0000
Message-ID: <596878.patch.59c306ea23d4@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/59c306ea23d4e36e8251c0772726736f99499760
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SoCo/SoCo/compare/v0.32.2...v0.32.5

Changelog: https://github.com/SoCo/SoCo/releases/tag/v0.32.5
---
 pkgs/development/python-modules/soco/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/soco/default.nix b/pkgs/development/python-modules/soco/default.nix
index 9237b8ee7faf..d8ea3afac6d2 100644
--- a/pkgs/development/python-modules/soco/default.nix
+++ b/pkgs/development/python-modules/soco/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "soco";
-  version = "0.32.2";
+  version = "0.32.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SoCo";
     repo = "SoCo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-m7THP4vlQm2x2N+BxyZ0GOFCEzW/SZu4WZrfgNhnHyk=";
+    hash = "sha256-PPJ+//Olr2ZCtH6L6sCqCw5qCKtmkbYm3K7gJuSTHlg=";
   };
 
   postPatch = ''
