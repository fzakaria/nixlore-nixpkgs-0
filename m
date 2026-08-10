From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] asahi-audio: 4.0 -> 4.1
Date: Mon, 10 Aug 2026 15:46:33 +0000
Message-ID: <551181.patch.13864e82bfa1@nixpkgs.nixlore.dev>
In-Reply-To: <551181@nixpkgs.nixlore.dev>
References: <551181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551181/commits/13864e82bfa18574f709163c2c1eaea84a326886
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AsahiLinux/asahi-audio/compare/v4.0...v4.1

Changelog: https://github.com/AsahiLinux/asahi-audio/releases/tag/v4.1
---
 pkgs/by-name/as/asahi-audio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/asahi-audio/package.nix b/pkgs/by-name/as/asahi-audio/package.nix
index c256a4221570..7756ef888771 100644
--- a/pkgs/by-name/as/asahi-audio/package.nix
+++ b/pkgs/by-name/as/asahi-audio/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "asahi-audio";
-  version = "4.0";
+  version = "4.1";
 
   src = fetchFromGitHub {
     owner = "AsahiLinux";
     repo = "asahi-audio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Tp+yL7SbzowYcCrfI7UU+5GeIJtyBMuE7KhcYmA1+hw=";
+    hash = "sha256-4UOng1M/nVE/2OkKf+kqCdea4mUCvktW2M0x5Um4CPI=";
   };
 
   makeFlags = [
