From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] radicle-ci-broker: add radicle team as maintainer
Date: Mon, 30 Mar 2026 18:07:07 +0000
Message-ID: <505062.patch.edc421047abc@nixpkgs.nixlore.dev>
In-Reply-To: <505062@nixpkgs.nixlore.dev>
References: <505062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505062/commits/edc421047abc58cdadf698c24b60ad182c4c4ee8
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dcb8521ca855c047628e8ad34b8a2823e211947e)
---
 pkgs/by-name/ra/radicle-ci-broker/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/radicle-ci-broker/package.nix b/pkgs/by-name/ra/radicle-ci-broker/package.nix
index f2d8591da9e2..3878351a25f3 100644
--- a/pkgs/by-name/ra/radicle-ci-broker/package.nix
+++ b/pkgs/by-name/ra/radicle-ci-broker/package.nix
@@ -73,7 +73,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       mit
       asl20
     ];
-    maintainers = with lib.maintainers; [ defelo ];
+    teams = [ lib.teams.radicle ];
     mainProgram = "cib";
   };
 })
