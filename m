From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] utf8cpp: add doronbehar to maintainers
Date: Sun, 19 Apr 2026 19:34:28 +0000
Message-ID: <511530.patch.095a9c0a9ff2@nixpkgs.nixlore.dev>
In-Reply-To: <511530@nixpkgs.nixlore.dev>
References: <511530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511530/commits/095a9c0a9ff2268a9ccd8c1b635cd36fa97590da
X-GitHub-Login: sarahec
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
