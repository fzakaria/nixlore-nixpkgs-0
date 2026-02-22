From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf: add hythera as maintainer
Date: Sun, 22 Feb 2026 15:28:44 +0000
Message-ID: <493065.patch.e2b71655e7b9@nixpkgs.nixlore.dev>
In-Reply-To: <493065@nixpkgs.nixlore.dev>
References: <493065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493065/commits/e2b71655e7b9eea81129fac1b9ec930773d5deee
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
