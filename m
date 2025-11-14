From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] onlyoffice-documentserver: raboof maintainer instead of Sandro
Date: Fri, 14 Nov 2025 12:59:44 +0000
Message-ID: <461566.patch.f4170f46b153@nixpkgs.nixlore.dev>
In-Reply-To: <461566@nixpkgs.nixlore.dev>
References: <461566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461566/commits/f4170f46b153365e1c2c42e768d5701418b3ad03
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sandro expressed desire to transfer maintainership of this
package. While I don't expect to be a super active maintainer,
I do use this package and am relatively familiar with its
internals, so I can take this on.
---
 pkgs/by-name/on/onlyoffice-documentserver/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/on/onlyoffice-documentserver/package.nix b/pkgs/by-name/on/onlyoffice-documentserver/package.nix
index 38a5dfa8978f..05f3748690f2 100644
--- a/pkgs/by-name/on/onlyoffice-documentserver/package.nix
+++ b/pkgs/by-name/on/onlyoffice-documentserver/package.nix
@@ -169,7 +169,7 @@ let
         "aarch64-linux"
       ];
       sourceProvenance = [ sourceTypes.binaryNativeCode ];
-      maintainers = with maintainers; [ SuperSandro2000 ];
+      maintainers = with maintainers; [ raboof ];
     };
   };
 in
