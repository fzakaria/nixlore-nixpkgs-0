From: "Isabell Hauel" <hauel@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upgrade link to projekt Homepage
Date: Wed, 25 Feb 2026 09:33:48 +0000
Message-ID: <493958.patch.8d7122a87123@nixpkgs.nixlore.dev>
In-Reply-To: <493958@nixpkgs.nixlore.dev>
References: <493958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493958/commits/8d7122a8712314faba2cbce2cc7f51882eb7e11e
X-GitHub-Login: Isabell-Hauel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/ashpd-demo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/as/ashpd-demo/package.nix b/pkgs/by-name/as/ashpd-demo/package.nix
index 8b986b420188..be1a3e1381cb 100644
--- a/pkgs/by-name/as/ashpd-demo/package.nix
+++ b/pkgs/by-name/as/ashpd-demo/package.nix
@@ -100,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Tool for playing with XDG desktop portals";
     mainProgram = "ashpd-demo";
-    homepage = "https://github.com/bilelmoussaoui/ashpd/tree/master/ashpd-demo";
+    homepage = "https://bilelmoussaoui.github.io/ashpd/ashpd/#demo";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ jtojnar ];
     platforms = lib.platforms.linux;
