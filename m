From: "Paul Joubert" <paul@trespaul.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inter: add maintainer trespaul
Date: Thu, 22 Oct 2026 21:26:19 +0000
Message-ID: <577536.patch.78e1118241b9@nixpkgs.nixlore.dev>
In-Reply-To: <577536@nixpkgs.nixlore.dev>
References: <577536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577536/commits/78e1118241b9c2699108650c084433e3051d1bfd
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inter/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/inter/package.nix b/pkgs/by-name/in/inter/package.nix
index d633128504c1..a52302b358a5 100644
--- a/pkgs/by-name/in/inter/package.nix
+++ b/pkgs/by-name/in/inter/package.nix
@@ -28,6 +28,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Typeface specially designed for user interfaces";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ demize ];
+    maintainers = with lib.maintainers; [
+      demize
+      trespaul
+    ];
   };
 })
