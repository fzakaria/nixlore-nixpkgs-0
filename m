From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord-rich-presence-plex: 2.16.0 -> 3.0.0
Date: Sat, 28 Feb 2026 22:32:53 +0000
Message-ID: <495335.patch.9da39172a8b8@nixpkgs.nixlore.dev>
In-Reply-To: <495335@nixpkgs.nixlore.dev>
References: <495335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495335/commits/9da39172a8b86aed3dbb2597448d98ea881e2122
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/discord-rich-presence-plex/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/discord-rich-presence-plex/package.nix b/pkgs/by-name/di/discord-rich-presence-plex/package.nix
index 7ee4a6204309..47bc32a5beec 100644
--- a/pkgs/by-name/di/discord-rich-presence-plex/package.nix
+++ b/pkgs/by-name/di/discord-rich-presence-plex/package.nix
@@ -8,13 +8,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "discord-rich-presence-plex";
-  version = "2.16.0";
+  version = "3.0.0";
   pyproject = false;
   src = fetchFromGitHub {
     owner = "phin05";
     repo = "discord-rich-presence-plex";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-e1r0w72IOEY5XsjANkAHbfPYEf1B8n6KYVLMWFSLs0g=";
+    hash = "sha256-RvsS47059YdxKSo6sy+zglY1YxzyJmZTmo/DIKX1xqU=";
   };
 
   nativeBuildInputs = [
