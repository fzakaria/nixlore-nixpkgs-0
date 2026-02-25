From: "isabell" <isabell.hauel@desy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ashpd-demo: update homepage
Date: Wed, 25 Feb 2026 10:24:39 +0000
Message-ID: <493982.patch.02bcde7aef7e@nixpkgs.nixlore.dev>
In-Reply-To: <493982@nixpkgs.nixlore.dev>
References: <493982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493982/commits/02bcde7aef7e654d7dcd0692d526e0589e926c5a
X-GitHub-Login: Isabell-Hauel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/ashpd-demo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/as/ashpd-demo/package.nix b/pkgs/by-name/as/ashpd-demo/package.nix
index 8b986b420188..d4db568701ff 100644
--- a/pkgs/by-name/as/ashpd-demo/package.nix
+++ b/pkgs/by-name/as/ashpd-demo/package.nix
@@ -100,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Tool for playing with XDG desktop portals";
     mainProgram = "ashpd-demo";
-    homepage = "https://github.com/bilelmoussaoui/ashpd/tree/master/ashpd-demo";
+    homepage = "https://github.com/bilelmoussaoui/ashpd/tree/main/demo/client";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ jtojnar ];
     platforms = lib.platforms.linux;
