From: "Anne Jan Brouwer" <brouwer@annejan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] qtpass: 1.7.0 -> 1.8.1
Date: Fri, 18 Sep 2026 22:13:44 +0000
Message-ID: <564728.patch.c59b51d34b36@nixpkgs.nixlore.dev>
In-Reply-To: <564728@nixpkgs.nixlore.dev>
References: <564728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564728/commits/c59b51d34b36201a268c957fddb626ed8322d122
X-GitHub-Login: annejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/IJHack/QtPass/releases/tag/v1.8.0
https://github.com/IJHack/QtPass/releases/tag/v1.8.1

Co-Authored-By: Claude Opus 5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01JuQsrHonihp1nARE7bzstc
---
 pkgs/by-name/qt/qtpass/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qt/qtpass/package.nix b/pkgs/by-name/qt/qtpass/package.nix
index 5b6fa8274981..2ad121bb7e6b 100644
--- a/pkgs/by-name/qt/qtpass/package.nix
+++ b/pkgs/by-name/qt/qtpass/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qtpass";
-  version = "1.7.0";
+  version = "1.8.1";
 
   src = fetchFromGitHub {
     owner = "IJHack";
     repo = "QtPass";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0qbKM24v7xRiuBEs+rHP2l1W8bCl7uJRc3jzpDdjp/c=";
+    hash = "sha256-FDqRM7wMyxWBHWg5LYIlXoL4RAtx3wK45IIXn0Z4zXM=";
   };
 
   postPatch = ''
