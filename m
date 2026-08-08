From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sby: add carlossless as maintainer
Date: Sat, 08 Aug 2026 07:01:50 +0000
Message-ID: <550409.patch.b4724b50ecad@nixpkgs.nixlore.dev>
In-Reply-To: <550409@nixpkgs.nixlore.dev>
References: <550409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550409/commits/b4724b50ecadcc10d38e5e10c94625d9e1c1364c
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sby/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sb/sby/package.nix b/pkgs/by-name/sb/sby/package.nix
index f35c9e3012cc..442ab21f8e9b 100644
--- a/pkgs/by-name/sb/sby/package.nix
+++ b/pkgs/by-name/sb/sby/package.nix
@@ -93,6 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [
       thoughtpolice
+      carlossless
     ];
     mainProgram = "sby";
     platforms = lib.platforms.all;
