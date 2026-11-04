From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] feh: add maintainer evanwporter
Date: Wed, 04 Nov 2026 06:25:10 +0000
Message-ID: <583017.patch.2daaf1d59d7b@nixpkgs.nixlore.dev>
In-Reply-To: <583017@nixpkgs.nixlore.dev>
References: <583017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583017/commits/2daaf1d59d7b4eed9b2c53e2dbfe0cb4d9be7b27
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feh/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fe/feh/package.nix b/pkgs/by-name/fe/feh/package.nix
index 5ed91c0ef031..b4f27caa7fe0 100644
--- a/pkgs/by-name/fe/feh/package.nix
+++ b/pkgs/by-name/fe/feh/package.nix
@@ -103,6 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit-feh;
     maintainers = with lib.maintainers; [
       gepbird
+      evanwporter
     ];
     platforms = lib.platforms.unix;
     mainProgram = "feh";
