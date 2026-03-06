From: "Samuel Meenzen" <samuel@meenzen.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/zammad: add meenzen as maintainer
Date: Fri, 06 Mar 2026 09:58:54 +0000
Message-ID: <497156.patch.3bbdf0ae9628@nixpkgs.nixlore.dev>
In-Reply-To: <497156@nixpkgs.nixlore.dev>
References: <497156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497156/commits/3bbdf0ae962895d34120acfe2c21bdc35dbffead
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
