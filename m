From: =?utf-8?q?Thomas_M=C3=BCller?= <git@tom94.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tev: unbreak on darwin
Date: Fri, 14 Nov 2025 10:40:24 +0000
Message-ID: <461534.patch.0a253c535b67@nixpkgs.nixlore.dev>
In-Reply-To: <461534@nixpkgs.nixlore.dev>
References: <461534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461534/commits/0a253c535b67b08364aedb17a189ec3c91791325
X-GitHub-Login: Tom94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tev/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/te/tev/package.nix b/pkgs/by-name/te/tev/package.nix
index 8e74dab5c9fd..36c6a1eb5573 100644
--- a/pkgs/by-name/te/tev/package.nix
+++ b/pkgs/by-name/te/tev/package.nix
@@ -86,6 +86,5 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ tom94 ];
     platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin; # needs apple frameworks + SDK fix? see #205247
   };
 }
