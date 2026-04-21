From: "Freya Arbjerg" <freya@arbjerg.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mangowc: Update homepage
Date: Tue, 21 Apr 2026 23:28:52 +0000
Message-ID: <512222.patch.3f93f37db2c8@nixpkgs.nixlore.dev>
In-Reply-To: <512222@nixpkgs.nixlore.dev>
References: <512222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512222/commits/3f93f37db2c891a092d09bbaa2ee3a81231a4547
X-GitHub-Login: freyacodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mangowc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mangowc/package.nix b/pkgs/by-name/ma/mangowc/package.nix
index 1402ed55f078..1c35e6d5ef26 100644
--- a/pkgs/by-name/ma/mangowc/package.nix
+++ b/pkgs/by-name/ma/mangowc/package.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     mainProgram = "mango";
     description = "Lightweight and feature-rich Wayland compositor based on dwl";
-    homepage = "https://github.com/mangowm/mango";
+    homepage = "https://mangowm.github.io";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ hustlerone ];
     platforms = lib.platforms.linux;
