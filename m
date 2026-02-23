From: "nikp123" <nikp123@e.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] platformio-chrootenv: add nikp123 as maintainer
Date: Mon, 23 Feb 2026 15:32:02 +0000
Message-ID: <493365.patch.8cc89f6ea8eb@nixpkgs.nixlore.dev>
In-Reply-To: <493365@nixpkgs.nixlore.dev>
References: <493365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493365/commits/8cc89f6ea8eb92fed700dfb84d519c7a6f029e11
X-GitHub-Login: nikp123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/pl/platformio-chrootenv/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pl/platformio-chrootenv/package.nix b/pkgs/by-name/pl/platformio-chrootenv/package.nix
index 1a0f6fe5644f..4dd6c4aee6fd 100644
--- a/pkgs/by-name/pl/platformio-chrootenv/package.nix
+++ b/pkgs/by-name/pl/platformio-chrootenv/package.nix
@@ -45,7 +45,10 @@ buildFHSEnv {
   meta = {
     description = "Open source ecosystem for IoT development";
     homepage = "https://platformio.org";
-    maintainers = with lib.maintainers; [ mog ];
+    maintainers = with lib.maintainers; [
+      mog
+      nikp123
+    ];
     license = lib.licenses.asl20;
     platforms = with lib.platforms; linux;
   };
