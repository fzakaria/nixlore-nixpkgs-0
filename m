From: "Pasquale Di Maria" <pk93@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itch: fix changelog
Date: Wed, 24 Jun 2026 09:12:19 +0000
Message-ID: <534869.patch.078bcb823850@nixpkgs.nixlore.dev>
In-Reply-To: <534869@nixpkgs.nixlore.dev>
References: <534869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534869/commits/078bcb823850a4e1537ee84f76aa4888996c9f31
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/itch/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/it/itch/package.nix b/pkgs/by-name/it/itch/package.nix
index a35d83f41f23..8fd0def5db54 100644
--- a/pkgs/by-name/it/itch/package.nix
+++ b/pkgs/by-name/it/itch/package.nix
@@ -94,7 +94,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   meta = {
     description = "Best way to play itch.io games";
     homepage = "https://github.com/itchio/itch";
-    changelog = "https://github.com/itchio/itch/releases/tag/v${version}-canary";
+    changelog = "https://github.com/itchio/itch/releases/tag/v${version}";
     license = lib.licenses.mit;
     platforms = [ "x86_64-linux" ];
     sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
