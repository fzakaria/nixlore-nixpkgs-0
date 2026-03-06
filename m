From: "Samuel Meenzen" <samuel@meenzen.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] zammad: add meenzen as maintainer
Date: Fri, 06 Mar 2026 09:58:53 +0000
Message-ID: <497156.patch.e2814fc148b5@nixpkgs.nixlore.dev>
In-Reply-To: <497156@nixpkgs.nixlore.dev>
References: <497156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497156/commits/e2814fc148b5450768b0782c50f8b96c84c38274
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zammad/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/za/zammad/package.nix b/pkgs/by-name/za/zammad/package.nix
index 145a9c783b06..825dbb116d5d 100644
--- a/pkgs/by-name/za/zammad/package.nix
+++ b/pkgs/by-name/za/zammad/package.nix
@@ -144,6 +144,7 @@ stdenvNoCC.mkDerivation {
     maintainers = with lib.maintainers; [
       taeer
       netali
+      meenzen
     ];
   };
 }
