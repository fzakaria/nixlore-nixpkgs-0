From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] shattered-pixel-dungeon: generic: add philocalyst as maintainer
Date: Tue, 19 May 2026 00:41:00 +0000
Message-ID: <521772.patch.71f27a53341e@nixpkgs.nixlore.dev>
In-Reply-To: <521772@nixpkgs.nixlore.dev>
References: <521772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521772/commits/71f27a53341e57e7f65d69fdb261774c45446df7
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shattered-pixel-dungeon/generic.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shattered-pixel-dungeon/generic.nix b/pkgs/by-name/sh/shattered-pixel-dungeon/generic.nix
index 9c2a4b12d5c9..97c1f92a39bf 100644
--- a/pkgs/by-name/sh/shattered-pixel-dungeon/generic.nix
+++ b/pkgs/by-name/sh/shattered-pixel-dungeon/generic.nix
@@ -134,7 +134,10 @@ stdenv.mkDerivation (
           binaryBytecode # deps
         ];
         license = lib.licenses.gpl3Plus;
-        maintainers = with lib.maintainers; [ fgaz ];
+        maintainers = with lib.maintainers; [
+      fgaz
+      philocalyst
+    ];
         platforms = lib.platforms.all;
         mainProgram = pname;
       }
