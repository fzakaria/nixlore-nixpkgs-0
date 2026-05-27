From: "Adriel Velazquez" <AdrielVelazquez@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] antigravity-cli: add adrielvelazquez as maintainer
Date: Wed, 27 May 2026 15:39:33 +0000
Message-ID: <524900.patch.72ebf4784227@nixpkgs.nixlore.dev>
In-Reply-To: <524900@nixpkgs.nixlore.dev>
References: <524900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524900/commits/72ebf478422772cd0067d392c209ddf71aafdfc1
X-GitHub-Login: AdrielVelazquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antigravity-cli/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
index 55bf2c5957d5..a34da5b5133e 100644
--- a/pkgs/by-name/an/antigravity-cli/package.nix
+++ b/pkgs/by-name/an/antigravity-cli/package.nix
@@ -68,7 +68,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Google's Go-based terminal user interface (TUI) agent client";
     homepage = "https://antigravity.google";
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ u3kkasha ];
+    maintainers = with lib.maintainers; [
+      adrielvelazquez
+      u3kkasha
+    ];
     platforms = lib.attrNames sources;
     mainProgram = "agy";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
