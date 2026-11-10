From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flare-signal: add marcel to maintainers
Date: Tue, 10 Nov 2026 21:02:25 +0000
Message-ID: <586393.patch.d5660a1d13cd@nixpkgs.nixlore.dev>
In-Reply-To: <586393@nixpkgs.nixlore.dev>
References: <586393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586393/commits/d5660a1d13cda381d9e6b061abefecc2a0439303
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flare-signal/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flare-signal/package.nix b/pkgs/by-name/fl/flare-signal/package.nix
index 9989caa7254b..530ea5bf6239 100644
--- a/pkgs/by-name/fl/flare-signal/package.nix
+++ b/pkgs/by-name/fl/flare-signal/package.nix
@@ -82,7 +82,10 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "flare";
     homepage = "https://gitlab.com/schmiddi-on-mobile/flare";
     license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ dotlambda ];
+    maintainers = with lib.maintainers; [
+      dotlambda
+      marcel
+    ];
     platforms = lib.platforms.linux;
   };
 })
