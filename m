From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buzz-cli: add kleinbem as co-maintainer
Date: Sat, 03 Oct 2026 01:35:59 +0000
Message-ID: <569636.patch.04b53492696e@nixpkgs.nixlore.dev>
In-Reply-To: <569636@nixpkgs.nixlore.dev>
References: <569636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569636/commits/04b53492696efab675b8c7ff217381bc0394d086
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/bu/buzz-cli/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bu/buzz-cli/package.nix b/pkgs/by-name/bu/buzz-cli/package.nix
index 6ed02fa5d5af..57b49aa2681c 100644
--- a/pkgs/by-name/bu/buzz-cli/package.nix
+++ b/pkgs/by-name/bu/buzz-cli/package.nix
@@ -43,7 +43,10 @@ rustPlatform.buildRustPackage {
     homepage = "https://github.com/block/buzz";
     license = lib.licenses.asl20;
     mainProgram = "buzz";
-    maintainers = [ lib.maintainers.sebfried ];
+    maintainers = with lib.maintainers; [
+      sebfried
+      kleinbem
+    ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 }
