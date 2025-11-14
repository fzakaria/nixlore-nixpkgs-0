From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/onlyoffice: update maintainership
Date: Fri, 14 Nov 2025 12:59:45 +0000
Message-ID: <461566.patch.6efa083e1704@nixpkgs.nixlore.dev>
In-Reply-To: <461566@nixpkgs.nixlore.dev>
References: <461566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461566/commits/6efa083e1704d0e1137ed11e1bf3bdb8a8dee66e
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sandro expressed desire to transfer maintainership of this package.
While I don't expect to be a super active maintainer, I do use this
package and am relatively familiar with its internals, so I can take
this on.
---
 nixos/modules/services/web-apps/onlyoffice.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-apps/onlyoffice.nix b/nixos/modules/services/web-apps/onlyoffice.nix
index 88b194091651..84729f5679d0 100644
--- a/nixos/modules/services/web-apps/onlyoffice.nix
+++ b/nixos/modules/services/web-apps/onlyoffice.nix
@@ -343,4 +343,6 @@ in
 
     users.groups.onlyoffice = { };
   };
+
+  meta.maintainers = with lib.maintainers; [ raboof ];
 }
