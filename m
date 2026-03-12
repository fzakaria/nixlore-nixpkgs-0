From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lilypond: adopt
Date: Thu, 12 Mar 2026 22:57:45 +0000
Message-ID: <499396.patch.07625cbd87c1@nixpkgs.nixlore.dev>
In-Reply-To: <499396@nixpkgs.nixlore.dev>
References: <499396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499396/commits/07625cbd87c1fd884c888f03b21fc8099b444e01
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lilypond/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/lilypond/package.nix b/pkgs/by-name/li/lilypond/package.nix
index e9e2aeb9cb15..e18023db30f5 100644
--- a/pkgs/by-name/li/lilypond/package.nix
+++ b/pkgs/by-name/li/lilypond/package.nix
@@ -141,6 +141,7 @@ stdenv.mkDerivation (finalAttrs: {
       ofl # mf/
     ];
     maintainers = with lib.maintainers; [
+      eclairevoyant
       yurrriq
     ];
     platforms = lib.platforms.all;
