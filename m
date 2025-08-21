From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] moor: add getchoo to maintainers
Date: Thu, 21 Aug 2025 21:27:42 +0000
Message-ID: <435670.patch.ccb8f2abccd2@nixpkgs.nixlore.dev>
In-Reply-To: <435670@nixpkgs.nixlore.dev>
References: <435670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435670/commits/ccb8f2abccd2af5be25cc7c29d42922a690dfaf5
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moor/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/moor/package.nix b/pkgs/by-name/mo/moor/package.nix
index 1841e54fabcc..15300c423454 100644
--- a/pkgs/by-name/mo/moor/package.nix
+++ b/pkgs/by-name/mo/moor/package.nix
@@ -48,6 +48,9 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/walles/moor/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd2WithViews;
     mainProgram = "moor";
-    maintainers = with lib.maintainers; [ foo-dogsquared ];
+    maintainers = with lib.maintainers; [
+      foo-dogsquared
+      getchoo
+    ];
   };
 })
