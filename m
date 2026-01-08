From: "Misaka13514" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hmcl: add Misaka13514 to maintainers
Date: Thu, 08 Jan 2026 05:27:17 +0000
Message-ID: <477976.patch.e8cbb100e8ab@nixpkgs.nixlore.dev>
In-Reply-To: <477976@nixpkgs.nixlore.dev>
References: <477976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477976/commits/e8cbb100e8aba8619b5b7b16c96c79a6e74ebc54
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
