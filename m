From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] galene: fix changelog URL
Date: Fri, 31 Jul 2026 07:28:17 +0000
Message-ID: <547659.patch.b0436caee07f@nixpkgs.nixlore.dev>
In-Reply-To: <547659@nixpkgs.nixlore.dev>
References: <547659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547659/commits/b0436caee07f94a2567842def7fad4ce11464bc8
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/galene/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ga/galene/package.nix b/pkgs/by-name/ga/galene/package.nix
index c4fcffc2c263..ae7897699aa3 100644
--- a/pkgs/by-name/ga/galene/package.nix
+++ b/pkgs/by-name/ga/galene/package.nix
@@ -45,7 +45,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Videoconferencing server that is easy to deploy, written in Go";
     homepage = "https://github.com/jech/galene";
-    changelog = "https://github.com/jech/galene/raw/${finalAttrs.src.tag}/CHANGES";
+    changelog = "https://github.com/jech/galene/blob/${finalAttrs.src.tag}/CHANGES";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
     teams = [ lib.teams.ngi ];
