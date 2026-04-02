From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] utf8cpp: add doronbehar to maintainers
Date: Thu, 02 Apr 2026 19:11:44 +0000
Message-ID: <506096.patch.aad4050986ec@nixpkgs.nixlore.dev>
In-Reply-To: <506096@nixpkgs.nixlore.dev>
References: <506096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506096/commits/aad4050986ec0a4c036ea6e9f06403fa1281ad42
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ut/utf8cpp/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ut/utf8cpp/package.nix b/pkgs/by-name/ut/utf8cpp/package.nix
index a21fecf00858..a97a1043b555 100644
--- a/pkgs/by-name/ut/utf8cpp/package.nix
+++ b/pkgs/by-name/ut/utf8cpp/package.nix
@@ -28,7 +28,10 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/nemtrif/utfcpp/releases/tag/v${finalAttrs.version}";
     description = "UTF-8 with C++ in a Portable Way";
     license = lib.licenses.boost;
-    maintainers = with lib.maintainers; [ jobojeha ];
+    maintainers = with lib.maintainers; [
+      jobojeha
+      doronbehar
+    ];
     platforms = lib.platforms.all;
   };
 })
