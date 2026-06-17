From: =?utf-8?q?Pedro_Magalh=C3=A3es?= <pedrojrmagalhaes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add 74k1 to nixos sure module
Date: Wed, 17 Jun 2026 08:56:24 +0000
Message-ID: <532586.patch.ab07fe7308c0@nixpkgs.nixlore.dev>
In-Reply-To: <532586@nixpkgs.nixlore.dev>
References: <532586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532586/commits/ab07fe7308c0742133a3bcd11deb48804116ec9e
X-GitHub-Login: pjrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/sure.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/sure.nix b/nixos/modules/services/web-apps/sure.nix
index a7ef67325771..f41cc9b36745 100644
--- a/nixos/modules/services/web-apps/sure.nix
+++ b/nixos/modules/services/web-apps/sure.nix
@@ -575,6 +575,7 @@ in
   );
 
   meta.maintainers = with lib.maintainers; [
+    _74k1
     pjrm
   ];
 
