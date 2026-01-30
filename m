From: "Ignacio Perez" <ignacio@feuer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cartero: add _0xErwin1 to maintainers
Date: Fri, 30 Jan 2026 11:54:36 +0000
Message-ID: <485300.patch.6c3c0d8107dc@nixpkgs.nixlore.dev>
In-Reply-To: <485300@nixpkgs.nixlore.dev>
References: <485300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485300/commits/6c3c0d8107dc410e172723e716ca2c2bf1b05511
X-GitHub-Login: 0xErwin1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cartero/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/cartero/package.nix b/pkgs/by-name/ca/cartero/package.nix
index a80124417b7b..6eac5f87ae69 100644
--- a/pkgs/by-name/ca/cartero/package.nix
+++ b/pkgs/by-name/ca/cartero/package.nix
@@ -85,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       aleksana
       amerino
+      _0xErwin1
     ];
     platforms = lib.platforms.linux;
   };
