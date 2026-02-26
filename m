From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] librewolf: add hythera as maintainer
Date: Thu, 26 Feb 2026 19:56:51 +0000
Message-ID: <494471.patch.e467be56ef7b@nixpkgs.nixlore.dev>
In-Reply-To: <494471@nixpkgs.nixlore.dev>
References: <494471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494471/commits/e467be56ef7b0fefa329cc6448953095c9ce695a
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e2b71655e7b9eea81129fac1b9ec930773d5deee)
---
 pkgs/by-name/li/librewolf-unwrapped/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/librewolf-unwrapped/package.nix b/pkgs/by-name/li/librewolf-unwrapped/package.nix
index b84d93e24397..a3826334a130 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-unwrapped/package.nix
@@ -31,6 +31,7 @@ in
     maintainers = with lib.maintainers; [
       dwrege
       fpletz
+      hythera
     ];
     platforms = lib.platforms.unix;
     broken = stdenv.buildPlatform.is32bit;
