From: "Samuel Meenzen" <samuel@meenzen.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] zammad: add meenzen as maintainer
Date: Sun, 08 Mar 2026 02:05:25 +0000
Message-ID: <497766.patch.362a8b9c9799@nixpkgs.nixlore.dev>
In-Reply-To: <497766@nixpkgs.nixlore.dev>
References: <497766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497766/commits/362a8b9c9799347ef36ba7e5f3515368d021d87d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e2814fc148b5450768b0782c50f8b96c84c38274)
---
 pkgs/by-name/za/zammad/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/za/zammad/package.nix b/pkgs/by-name/za/zammad/package.nix
index f391781d3672..47af365175d7 100644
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
