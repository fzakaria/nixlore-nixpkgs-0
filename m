From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matlab-language-server: 1.3.15 -> 1.3.16
Date: Thu, 12 Nov 2026 17:12:41 +0000
Message-ID: <587273.patch.684a93f8f067@nixpkgs.nixlore.dev>
In-Reply-To: <587273@nixpkgs.nixlore.dev>
References: <587273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587273/commits/684a93f8f0672657a151fd898b82e297c7ebb0c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matlab-language-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matlab-language-server/package.nix b/pkgs/by-name/ma/matlab-language-server/package.nix
index 017b7f12f259..c4cbaf9ee781 100644
--- a/pkgs/by-name/ma/matlab-language-server/package.nix
+++ b/pkgs/by-name/ma/matlab-language-server/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "matlab-language-server";
-  version = "1.3.15";
+  version = "1.3.16";
 
   src = fetchFromGitHub {
     owner = "mathworks";
     repo = "matlab-language-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lcLI2tirXSAk/8gjSMOgiiTqiZpojyJTU2n8/NVOFMk=";
+    hash = "sha256-Yw3J6N8ICClrj/NdQSBveV0e/GNe2ZYVrjrGGwQNnh4=";
   };
 
-  npmDepsHash = "sha256-lyIxWcmARqZVaqPuL1xu4VBQnWCCuCBlAlEdj8IZvn8=";
+  npmDepsHash = "sha256-ddqgG6416zNwH74d1VsyQRprDWBwrBpnX0AtCfJCMgs=";
 
   npmBuildScript = "package";
 
