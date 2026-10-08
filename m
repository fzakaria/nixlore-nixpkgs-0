From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] muffet: 2.11.5 -> 2.11.6
Date: Thu, 08 Oct 2026 17:30:43 +0000
Message-ID: <571806.patch.c29d5d349ca6@nixpkgs.nixlore.dev>
In-Reply-To: <571806@nixpkgs.nixlore.dev>
References: <571806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571806/commits/c29d5d349ca6df726699a6742eadbbacfa551f79
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/muffet/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/muffet/package.nix b/pkgs/by-name/mu/muffet/package.nix
index 6e119f51b85c..618a34d61f57 100644
--- a/pkgs/by-name/mu/muffet/package.nix
+++ b/pkgs/by-name/mu/muffet/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "muffet";
-  version = "2.11.5";
+  version = "2.11.6";
 
   src = fetchFromGitHub {
     owner = "raviqqe";
     repo = "muffet";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dPScTdOGR3cgcFBa09iez0/DkCugXseIGGRMiCPJeYo=";
+    hash = "sha256-UHe3sAulnd1rKIAb28grR9SXs/9V3uj9tdpw5evAvwI=";
   };
 
-  vendorHash = "sha256-FXV+wP22R3gPAMGbhyz/v1Rk7w6z2ovoWirbLM1Wl24=";
+  vendorHash = "sha256-GoecaFFd+F4fksluLuNCljFZsloPj+lpI0fdQBx9MjY=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
