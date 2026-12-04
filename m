From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocketchat-desktop: 4.19.4 -> 4.19.5
Date: Fri, 04 Dec 2026 14:43:52 +0000
Message-ID: <597526.patch.7e152025c457@nixpkgs.nixlore.dev>
In-Reply-To: <597526@nixpkgs.nixlore.dev>
References: <597526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597526/commits/7e152025c457db21aa640b0395bb0eb3ac9ea1b6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/RocketChat/Rocket.Chat.Electron/releases/tag/4.19.5

(cherry picked from commit 68faf12f2e9c5e731716e443ef307c580a891120)
---
 pkgs/by-name/ro/rocketchat-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/rocketchat-desktop/package.nix b/pkgs/by-name/ro/rocketchat-desktop/package.nix
index efa7008c3705..084aad81bc0f 100644
--- a/pkgs/by-name/ro/rocketchat-desktop/package.nix
+++ b/pkgs/by-name/ro/rocketchat-desktop/package.nix
@@ -22,13 +22,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocketchat-desktop";
-  version = "4.19.4";
+  version = "4.19.5";
 
   src = fetchFromGitHub {
     owner = "RocketChat";
     repo = "Rocket.Chat.Electron";
     tag = finalAttrs.version;
-    hash = "sha256-/9iIC2+pjV+nAOxxygtRgm6sCdYL7wDSmiRUS/1KEEw=";
+    hash = "sha256-zbuws5BMb7SVjxrLuf808/YHc5r8RVnhWg8MhpTX2E8=";
 
     # Remove after upstream updates to Yarn 4.15
     # https://github.com/RocketChat/Rocket.Chat.Electron/blob/master/package.json#L187
