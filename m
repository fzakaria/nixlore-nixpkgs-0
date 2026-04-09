From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] imapgoose: added maintainer
Date: Thu, 09 Apr 2026 03:16:05 +0000
Message-ID: <508164.patch.6b01c424537e@nixpkgs.nixlore.dev>
In-Reply-To: <508164@nixpkgs.nixlore.dev>
References: <508164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508164/commits/6b01c424537eb8fd2566a21982366307982e661b
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imapgoose/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/im/imapgoose/package.nix b/pkgs/by-name/im/imapgoose/package.nix
index cb1e4a6de2b3..eb843f9d57bb 100644
--- a/pkgs/by-name/im/imapgoose/package.nix
+++ b/pkgs/by-name/im/imapgoose/package.nix
@@ -47,6 +47,7 @@ buildGoModule rec {
     platforms = lib.platforms.unix;
     mainProgram = "imapgoose";
     maintainers = with lib.maintainers; [
+      philocalyst
       bobberb
     ];
   };
