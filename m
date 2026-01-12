From: "Guilherme Fontes" <48162143+gui-baeta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] auto-claude: 2.7.2 -> 2.7.4
Date: Mon, 12 Jan 2026 17:14:03 +0000
Message-ID: <479428.patch.8db9c2a5409e@nixpkgs.nixlore.dev>
In-Reply-To: <479428@nixpkgs.nixlore.dev>
References: <479428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479428/commits/8db9c2a5409ec8607756cd8e8d09a5e9ab9f9fa9
X-GitHub-Login: gui-wf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/auto-claude/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/auto-claude/package.nix b/pkgs/by-name/au/auto-claude/package.nix
index 07841de95fd4..af8c55277595 100644
--- a/pkgs/by-name/au/auto-claude/package.nix
+++ b/pkgs/by-name/au/auto-claude/package.nix
@@ -6,11 +6,11 @@
 }:
 let
   pname = "auto-claude";
-  version = "2.7.2";
+  version = "2.7.4";
 
   src = fetchurl {
     url = "https://github.com/AndyMik90/Auto-Claude/releases/download/v${version}/Auto-Claude-${version}-linux-x86_64.AppImage";
-    hash = "sha256-wI6jHRXnc2BcBEHzDDep5JJcpNLOFWzox4rWExBwUoA=";
+    hash = "sha256-8aq8WEv64ZpeEVkEU3+L6n2doP8AFeKM8BcnA+thups=";
   };
 
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
