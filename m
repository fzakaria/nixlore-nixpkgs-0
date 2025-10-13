From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] onedrivegui: add philipdb as maintainer
Date: Mon, 13 Oct 2025 17:52:08 +0000
Message-ID: <451736.patch.fa723864a6d9@nixpkgs.nixlore.dev>
In-Reply-To: <451736@nixpkgs.nixlore.dev>
References: <451736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451736/commits/fa723864a6d92ce897e4f42c13e749b62fa44ef4
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 63c58039afdcea3d8f0fbb399fd5bc5dff742011)
---
 pkgs/by-name/on/onedrivegui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/on/onedrivegui/package.nix b/pkgs/by-name/on/onedrivegui/package.nix
index 7f1538d0e154..15786a21c781 100644
--- a/pkgs/by-name/on/onedrivegui/package.nix
+++ b/pkgs/by-name/on/onedrivegui/package.nix
@@ -109,7 +109,7 @@ python3Packages.buildPythonApplication rec {
     description = "Simple GUI for Linux OneDrive Client, with multi-account support";
     mainProgram = "onedrivegui";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ philipdb ];
     platforms = lib.platforms.linux;
   };
 }
