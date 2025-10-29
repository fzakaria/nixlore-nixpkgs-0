From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dua: add defelo as maintainer
Date: Wed, 29 Oct 2025 11:23:23 +0000
Message-ID: <456703.patch.cf60f97fa76b@nixpkgs.nixlore.dev>
In-Reply-To: <456703@nixpkgs.nixlore.dev>
References: <456703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456703/commits/cf60f97fa76b1283fbd3129d511a6e39bee6c9c9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fb190ad3f3b890990799ad9987a18f58989290e1)
---
 pkgs/by-name/du/dua/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/du/dua/package.nix b/pkgs/by-name/du/dua/package.nix
index f85381031b43..02a7c9e65dd5 100644
--- a/pkgs/by-name/du/dua/package.nix
+++ b/pkgs/by-name/du/dua/package.nix
@@ -46,6 +46,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       figsoda
       killercup
+      defelo
     ];
     mainProgram = "dua";
   };
