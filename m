From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.ajt-card-management: 25.10.14.0 -> 26.2.21.0
Date: Sun, 22 Feb 2026 15:40:27 +0000
Message-ID: <493070.patch.6a2a1db53fd7@nixpkgs.nixlore.dev>
In-Reply-To: <493070@nixpkgs.nixlore.dev>
References: <493070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493070/commits/6a2a1db53fd7a8c8aa58149cc35ddead717ac462
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/addons/ajt-card-management/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/anki/addons/ajt-card-management/default.nix b/pkgs/by-name/an/anki/addons/ajt-card-management/default.nix
index 25a3f9a65c3d..8b1b316956fd 100644
--- a/pkgs/by-name/an/anki/addons/ajt-card-management/default.nix
+++ b/pkgs/by-name/an/anki/addons/ajt-card-management/default.nix
@@ -7,13 +7,13 @@
 
 anki-utils.buildAnkiAddon (finalAttrs: {
   pname = "ajt-card-management";
-  version = "25.10.14.0";
+  version = "26.2.21.0";
   src =
     (fetchFromGitHub {
       owner = "Ajatt-Tools";
       repo = "learn-now-button";
       rev = "v${finalAttrs.version}";
-      hash = "sha256-ebGMrEfDV9ZWtrV2AjiaNd7WMeNBHlaOBE2xL1x0nWs=";
+      hash = "sha256-9PLEEE9M+4LQX5xI7R/xORvykq9qf0k+Eo2UG71e1iM=";
       fetchSubmodules = true;
     })
     # HACK: remove when https://github.com/Ajatt-Tools/learn-now-button/pull/9 is released
