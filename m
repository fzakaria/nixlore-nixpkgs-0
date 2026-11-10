From: =?utf-8?q?O=C4=9Fuzhan_=C3=96zkaya?= <ozkaya.ogzhn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] google-fonts: add ozozka as maintainer
Date: Tue, 10 Nov 2026 15:37:38 +0000
Message-ID: <586187.patch.833d85d66fdb@nixpkgs.nixlore.dev>
In-Reply-To: <586187@nixpkgs.nixlore.dev>
References: <586187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586187/commits/833d85d66fdb5dd43e7029501317712ee895fe36
X-GitHub-Login: ozozka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-fonts/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/google-fonts/package.nix b/pkgs/by-name/go/google-fonts/package.nix
index 7ed77c46ced7..9eb60f888275 100644
--- a/pkgs/by-name/go/google-fonts/package.nix
+++ b/pkgs/by-name/go/google-fonts/package.nix
@@ -79,5 +79,6 @@ stdenvNoCC.mkDerivation {
     platforms = lib.platforms.all;
     hydraPlatforms = [ ];
     sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+    maintainers = with lib.maintainers; [ ozozka ];
   };
 }
