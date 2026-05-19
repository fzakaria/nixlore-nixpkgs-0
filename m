From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pokerth: added maintainer
Date: Tue, 19 May 2026 20:18:04 +0000
Message-ID: <522047.patch.1382e2e61472@nixpkgs.nixlore.dev>
In-Reply-To: <522047@nixpkgs.nixlore.dev>
References: <522047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522047/commits/1382e2e614728b9b2919b468843fd9ba7ff53b32
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pokerth/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/pokerth/package.nix b/pkgs/by-name/po/pokerth/package.nix
index d57e0ae41267..abe08a8e5c52 100644
--- a/pkgs/by-name/po/pokerth/package.nix
+++ b/pkgs/by-name/po/pokerth/package.nix
@@ -91,7 +91,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Poker game ${target}";
     mainProgram = "pokerth";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ obadz ];
+    maintainers = with lib.maintainers; [
+      obadz
+      philocalyst
+    ];
     platforms = lib.platforms.all;
   };
 })
