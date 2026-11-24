From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocketchat-desktop: 4.19.3 -> 4.19.4
Date: Tue, 24 Nov 2026 08:51:10 +0000
Message-ID: <592488.patch.277d55a891fc@nixpkgs.nixlore.dev>
In-Reply-To: <592488@nixpkgs.nixlore.dev>
References: <592488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592488/commits/277d55a891fcff0669a50b8e3c74336118967895
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/RocketChat/Rocket.Chat.Electron/releases/tag/4.19.4
---
 pkgs/by-name/ro/rocketchat-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/rocketchat-desktop/package.nix b/pkgs/by-name/ro/rocketchat-desktop/package.nix
index dceaba6a06e6..efa7008c3705 100644
--- a/pkgs/by-name/ro/rocketchat-desktop/package.nix
+++ b/pkgs/by-name/ro/rocketchat-desktop/package.nix
@@ -22,13 +22,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocketchat-desktop";
-  version = "4.19.3";
+  version = "4.19.4";
 
   src = fetchFromGitHub {
     owner = "RocketChat";
     repo = "Rocket.Chat.Electron";
     tag = finalAttrs.version;
-    hash = "sha256-6G43E11jYTqsTDCDM6VShMfdt2TwMW3oCto2YHDbaSM=";
+    hash = "sha256-/9iIC2+pjV+nAOxxygtRgm6sCdYL7wDSmiRUS/1KEEw=";
 
     # Remove after upstream updates to Yarn 4.15
     # https://github.com/RocketChat/Rocket.Chat.Electron/blob/master/package.json#L187
