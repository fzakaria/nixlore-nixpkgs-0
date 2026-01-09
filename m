From: "Misaka13514" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hmcl: add Misaka13514 to maintainers
Date: Fri, 09 Jan 2026 05:25:36 +0000
Message-ID: <478297.patch.1571c19dcceb@nixpkgs.nixlore.dev>
In-Reply-To: <478297@nixpkgs.nixlore.dev>
References: <478297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478297/commits/1571c19dcceb5e850f104affc1b538b7a1ee21ab
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e8cbb100e8aba8619b5b7b16c96c79a6e74ebc54)
---
 pkgs/by-name/hm/hmcl/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hm/hmcl/package.nix b/pkgs/by-name/hm/hmcl/package.nix
index 2c705e4b9a0c..4e29b086ad78 100644
--- a/pkgs/by-name/hm/hmcl/package.nix
+++ b/pkgs/by-name/hm/hmcl/package.nix
@@ -200,6 +200,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     maintainers = with lib.maintainers; [
       daru-san
+      Misaka13514
       moraxyc
     ];
     inherit (hmclJdk.meta) platforms;
