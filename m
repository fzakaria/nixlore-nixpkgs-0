From: "r4v3n6101" <raven6107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] uzdoom: add r4v3n6101 as maintainer
Date: Sun, 06 Sep 2026 15:17:39 +0000
Message-ID: <560575.patch.c8b9ec2d7a60@nixpkgs.nixlore.dev>
In-Reply-To: <560575@nixpkgs.nixlore.dev>
References: <560575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560575/commits/c8b9ec2d7a60249a3447bc0fb205be9f9f5c8ea6
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uz/uzdoom/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/uz/uzdoom/package.nix b/pkgs/by-name/uz/uzdoom/package.nix
index 203d3732ad70..82b80023850f 100644
--- a/pkgs/by-name/uz/uzdoom/package.nix
+++ b/pkgs/by-name/uz/uzdoom/package.nix
@@ -119,6 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       Gliczy
       keenanweaver
+      r4v3n6101
     ];
     platforms = with lib.platforms; linux ++ darwin;
     mainProgram = "uzdoom";
