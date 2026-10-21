From: "Felipe Duarte" <felipesdrs@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] commit-mono: add maintainer MisterKartoffel
Date: Wed, 21 Oct 2026 23:15:54 +0000
Message-ID: <577102.patch.75bc3c3f07e8@nixpkgs.nixlore.dev>
In-Reply-To: <577102@nixpkgs.nixlore.dev>
References: <577102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577102/commits/75bc3c3f07e87928728948a1b42f456a8bca5f42
X-GitHub-Login: MisterKartoffel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commit-mono/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/commit-mono/package.nix b/pkgs/by-name/co/commit-mono/package.nix
index c9855a095e4c..54c350336a73 100644
--- a/pkgs/by-name/co/commit-mono/package.nix
+++ b/pkgs/by-name/co/commit-mono/package.nix
@@ -26,7 +26,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Anonymous and neutral programming typeface focused on creating a better reading experience";
     homepage = "https://commitmono.com/";
     license = lib.licenses.ofl;
-    maintainers = with lib.maintainers; [ yoavlavi ];
+    maintainers = with lib.maintainers; [
+      MisterKartoffel
+      yoavlavi
+    ];
     platforms = lib.platforms.all;
   };
 })
