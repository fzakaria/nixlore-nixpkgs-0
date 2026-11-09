From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ashell: change maintainers to mBornand
Date: Mon, 09 Nov 2026 22:14:07 +0000
Message-ID: <585734.patch.b850a3518c7c@nixpkgs.nixlore.dev>
In-Reply-To: <585734@nixpkgs.nixlore.dev>
References: <585734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585734/commits/b850a3518c7c96b137392097c152fb47eff63e47
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

justDeeevin requested his removal in #585734
---
 pkgs/by-name/as/ashell/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/as/ashell/package.nix b/pkgs/by-name/as/ashell/package.nix
index 1b07d8548bcf..86decd6f9452 100644
--- a/pkgs/by-name/as/ashell/package.nix
+++ b/pkgs/by-name/as/ashell/package.nix
@@ -57,7 +57,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/MalpenZibo/ashell";
     license = lib.licenses.gpl3Plus;
     mainProgram = "ashell";
-    maintainers = with lib.maintainers; [ justdeeevin ];
+    maintainers = with lib.maintainers; [
+      mBornand
+    ];
     platforms = lib.platforms.linux;
   };
 })
