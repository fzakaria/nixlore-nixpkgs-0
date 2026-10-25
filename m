From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pitchfork: add anish to maintainers
Date: Sun, 25 Oct 2026 08:55:46 +0000
Message-ID: <578689.patch.009e3966fd02@nixpkgs.nixlore.dev>
In-Reply-To: <578689@nixpkgs.nixlore.dev>
References: <578689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578689/commits/009e3966fd020815a3b251c3f45e1bc74019d7b3
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/pi/pitchfork/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pitchfork/package.nix b/pkgs/by-name/pi/pitchfork/package.nix
index 5debdc9717c8..75df121dd3e6 100644
--- a/pkgs/by-name/pi/pitchfork/package.nix
+++ b/pkgs/by-name/pi/pitchfork/package.nix
@@ -99,7 +99,10 @@ rustPlatform.buildRustPackage (
       changelog = "https://github.com/jdx/pitchfork/blob/${finalAttrs.src.tag}/CHANGELOG.md";
       license = lib.licenses.mit;
       mainProgram = "pitchfork";
-      maintainers = with lib.maintainers; [ esteve ];
+      maintainers = with lib.maintainers; [
+        esteve
+        anish
+      ];
     };
   }
 )
