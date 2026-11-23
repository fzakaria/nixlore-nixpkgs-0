From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sidequest: expose src for nixpkgs-update
Date: Mon, 23 Nov 2026 07:48:34 +0000
Message-ID: <591997.patch.b3b7972bec25@nixpkgs.nixlore.dev>
In-Reply-To: <591997@nixpkgs.nixlore.dev>
References: <591997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591997/commits/b3b7972bec25733ef228000c2982b697df8e3e02
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/si/sidequest/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/si/sidequest/package.nix b/pkgs/by-name/si/sidequest/package.nix
index 81c690ce8e40..e48f8deb33ba 100644
--- a/pkgs/by-name/si/sidequest/package.nix
+++ b/pkgs/by-name/si/sidequest/package.nix
@@ -137,6 +137,10 @@ buildFHSEnv {
 
   runScript = "sidequest";
 
+  passthru = {
+    inherit (sidequest) src;
+  };
+
   meta = {
     description = "Open app store and side-loading tool for Android-based VR devices such as the Oculus Go, Oculus Quest or Moverio BT 300";
     homepage = "https://github.com/SideQuestVR/SideQuest";
