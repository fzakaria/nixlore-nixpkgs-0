From: "jk" <47693+sectore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] timr-tui: add sectore to maintainers
Date: Fri, 10 Apr 2026 13:18:53 +0000
Message-ID: <508611.patch.45ce1b21e9c1@nixpkgs.nixlore.dev>
In-Reply-To: <508611@nixpkgs.nixlore.dev>
References: <508611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508611/commits/45ce1b21e9c1ef21bbd0b5b74164f2c3385339c8
X-GitHub-Login: sectore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timr-tui/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/timr-tui/package.nix b/pkgs/by-name/ti/timr-tui/package.nix
index ec111a754fa3..41049ae40dc9 100644
--- a/pkgs/by-name/ti/timr-tui/package.nix
+++ b/pkgs/by-name/ti/timr-tui/package.nix
@@ -60,7 +60,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/sectore/timr-tui/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     mainProgram = "timr-tui";
-    maintainers = [ lib.maintainers.flokkq ];
+    maintainers = with lib.maintainers; [
+      flokkq
+      sectore
+    ];
     platforms = lib.platforms.unix;
   };
 })
