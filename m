From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sidequest: 1.4.1 -> 1.4.2
Date: Mon, 23 Nov 2026 07:48:35 +0000
Message-ID: <591997.patch.a02c21363486@nixpkgs.nixlore.dev>
In-Reply-To: <591997@nixpkgs.nixlore.dev>
References: <591997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591997/commits/a02c21363486b9e78f8d0ffb7d02acfdecb094c8
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/si/sidequest/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sidequest/package.nix b/pkgs/by-name/si/sidequest/package.nix
index e48f8deb33ba..b071aaf6eb3a 100644
--- a/pkgs/by-name/si/sidequest/package.nix
+++ b/pkgs/by-name/si/sidequest/package.nix
@@ -39,14 +39,14 @@
 }:
 let
   pname = "sidequest";
-  version = "1.4.1";
+  version = "1.4.2";
 
   sidequest = stdenv.mkDerivation {
     inherit pname version;
 
     src = fetchurl {
       url = "https://github.com/SideQuestVR/SideQuest/releases/download/v${version}/SideQuest-${version}.tar.xz";
-      hash = "sha256-R0jE3sr3QRBffGiVE1oNaYmg0irHVmS67Bb/WOLP5I4=";
+      hash = "sha256-1bCvcfnqpSkYt6csOzhzuDsofXT5x/Gy+TV7S7Sn4YA=";
     };
 
     nativeBuildInputs = [
@@ -154,7 +154,7 @@ buildFHSEnv {
     platforms = [ "x86_64-linux" ];
     mainProgram = "sidequest";
     knownVulnerabilities = [
-      "Uses EOL Electron 29, many known CVEs."
+      "Uses EOL Electron 41, many known CVEs."
     ];
   };
 }
