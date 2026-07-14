From: "Austin Eschweiler" <austin.eschweiler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] pocket-id: add esch to maintainers
Date: Tue, 14 Jul 2026 10:08:35 +0000
Message-ID: <541751.patch.8ab19452fe44@nixpkgs.nixlore.dev>
In-Reply-To: <541751@nixpkgs.nixlore.dev>
References: <541751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541751/commits/8ab19452fe443baf200112ea7932aa7737baa45e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3f0fdbd52d93b672298ef370540945e218ddb6e2)
---
 pkgs/by-name/po/pocket-id/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
index a140b213cdce..a272f6b422a0 100644
--- a/pkgs/by-name/po/pocket-id/package.nix
+++ b/pkgs/by-name/po/pocket-id/package.nix
@@ -107,6 +107,7 @@ buildGo127Module (finalAttrs: {
       marcusramberg
       tmarkus
       ymstnt
+      esch
     ];
     platforms = lib.platforms.unix;
   };
