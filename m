From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tsidp: 0.0.18 -> 0.0.21
Date: Tue, 01 Dec 2026 21:51:57 +0000
Message-ID: <596299.patch.14aff6e8b765@nixpkgs.nixlore.dev>
In-Reply-To: <596299@nixpkgs.nixlore.dev>
References: <596299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596299/commits/14aff6e8b765e2e12b4ada55e468e4e88d416799
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsidp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ts/tsidp/package.nix b/pkgs/by-name/ts/tsidp/package.nix
index 72c1063c274d..c35c6b36d723 100644
--- a/pkgs/by-name/ts/tsidp/package.nix
+++ b/pkgs/by-name/ts/tsidp/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "tsidp";
-  version = "0.0.18";
+  version = "0.0.21";
 
   src = fetchFromGitHub {
     owner = "tailscale";
     repo = "tsidp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oL+WH5iFVRd0erh3KfJrvUMIpZraomHoRzo5sh3duu0=";
+    hash = "sha256-1tWxqV+V4jbdhVVMQ+oxmIArs6puEK9UNAdLlT38pE0=";
   };
 
-  vendorHash = "sha256-X3o71xgGBFJM3Sspb+223NYsDwJ3jf+9lCWQxS6JDA8=";
+  vendorHash = "sha256-jbAFoiM/bhVkuxzCeUzgVCPt1Z3vNVEqtpW02Z5TaSo=";
 
   passthru.updateScript = nix-update-script { };
 
