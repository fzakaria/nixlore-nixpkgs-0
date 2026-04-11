From: "Samuel Meenzen" <samuel@meenzen.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] nixos/zammad: add meenzen as maintainer
Date: Sat, 11 Apr 2026 09:41:15 +0000
Message-ID: <508917.patch.0a2193ad7f1e@nixpkgs.nixlore.dev>
In-Reply-To: <508917@nixpkgs.nixlore.dev>
References: <508917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508917/commits/0a2193ad7f1e53c9f48541845926170163ae9744
X-GitHub-Login: garry-cairns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3bbdf0ae962895d34120acfe2c21bdc35dbffead)
---
 nixos/modules/services/development/zammad.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
index 8887c7b74b67..0f334975df12 100644
--- a/nixos/modules/services/development/zammad.nix
+++ b/nixos/modules/services/development/zammad.nix
@@ -423,5 +423,6 @@ in
   meta.maintainers = with lib.maintainers; [
     taeer
     netali
+    meenzen
   ];
 }
