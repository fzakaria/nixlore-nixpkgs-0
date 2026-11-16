From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dua: add @mfrw as maintainer
Date: Mon, 16 Nov 2026 23:07:38 +0000
Message-ID: <589225.patch.3c4f8a5885ee@nixpkgs.nixlore.dev>
In-Reply-To: <589225@nixpkgs.nixlore.dev>
References: <589225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589225/commits/3c4f8a5885eee7b95c7f4bc7ef5772a17ef823e0
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/by-name/du/dua/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/du/dua/package.nix b/pkgs/by-name/du/dua/package.nix
index b776294a5017..ace7a80b950a 100644
--- a/pkgs/by-name/du/dua/package.nix
+++ b/pkgs/by-name/du/dua/package.nix
@@ -60,6 +60,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       killercup
       defelo
+      mfrw
     ];
     mainProgram = "dua";
   };
