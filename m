From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] calibre: add debtquity as maintainer
Date: Tue, 08 Dec 2026 09:32:08 +0000
Message-ID: <599133.patch.4b02b0be998e@nixpkgs.nixlore.dev>
In-Reply-To: <599133@nixpkgs.nixlore.dev>
References: <599133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599133/commits/4b02b0be998e28da29a60fea96daec4b0756ad02
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* add self as maintainer to provide support for darwin platform
---
 pkgs/by-name/ca/calibre/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index cc001ccd91c0..a557ad741924 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -86,6 +86,7 @@ let
     maintainers = with lib.maintainers; [
       pSub
       sempiternal-aurora
+      debtquity
     ];
     platforms = lib.platforms.unix;
   };
