From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-eslint: 3.0.15 -> 3.1.4
Date: Sat, 22 Aug 2026 01:41:14 +0000
Message-ID: <555273.patch.23129fb5031f@nixpkgs.nixlore.dev>
In-Reply-To: <555273@nixpkgs.nixlore.dev>
References: <555273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555273/commits/23129fb5031f7cd75b4405f0fa81ed84ffc82b5a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coc-eslint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/coc-eslint/package.nix b/pkgs/by-name/co/coc-eslint/package.nix
index f7254641c164..4c29418e1d9c 100644
--- a/pkgs/by-name/co/coc-eslint/package.nix
+++ b/pkgs/by-name/co/coc-eslint/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "coc-eslint";
-  version = "3.0.15";
+  version = "3.1.4";
 
   src = fetchFromGitHub {
     owner = "neoclide";
     repo = "coc-eslint";
     tag = finalAttrs.version;
-    hash = "sha256-41mUQpiFzBWMRoK7aQu0Gu4FBsYZdHbHPzrSMZR6RLQ=";
+    hash = "sha256-sM/Q3rCiXvPEAI/U1GMezYo8bepr5V3VOiAZy3Qhldc=";
   };
 
-  npmDepsHash = "sha256-g5gLAtBmwsHBCDHPfcVPETH7+djh0piJ6nJYSsy9GJQ=";
+  npmDepsHash = "sha256-5DVkt6m/U2o1vncmkPHhyJygsFXR8oLK3D9bCy3M4Fs=";
 
   passthru.updateScript = nix-update-script { };
 
