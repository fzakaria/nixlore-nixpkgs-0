From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] arduino-ide: add maintainer iedame
Date: Fri, 17 Oct 2025 06:12:11 +0000
Message-ID: <452834.patch.e52b8e9a681a@nixpkgs.nixlore.dev>
In-Reply-To: <452834@nixpkgs.nixlore.dev>
References: <452834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452834/commits/e52b8e9a681abe19bd49ddb33e67934aeead6122
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arduino-ide/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arduino-ide/package.nix b/pkgs/by-name/ar/arduino-ide/package.nix
index 10ef56583a6d..76b6d956d922 100644
--- a/pkgs/by-name/ar/arduino-ide/package.nix
+++ b/pkgs/by-name/ar/arduino-ide/package.nix
@@ -32,7 +32,10 @@ appimageTools.wrapType2 {
     changelog = "https://github.com/arduino/arduino-ide/releases/tag/${version}";
     license = lib.licenses.agpl3Only;
     mainProgram = "arduino-ide";
-    maintainers = with lib.maintainers; [ clerie ];
+    maintainers = with lib.maintainers; [
+      clerie
+      iedame
+    ];
     platforms = [ "x86_64-linux" ];
   };
 }
