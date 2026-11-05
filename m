From: "Katsumi Takeuchi" <contact@recutita.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] level-zero: add recutita as maintainer
Date: Thu, 05 Nov 2026 08:43:32 +0000
Message-ID: <583517.patch.80d18aecf84c@nixpkgs.nixlore.dev>
In-Reply-To: <583517@nixpkgs.nixlore.dev>
References: <583517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583517/commits/80d18aecf84c33274a1f2dd294882436cedbecc5
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/level-zero/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/le/level-zero/package.nix b/pkgs/by-name/le/level-zero/package.nix
index d186eaf45030..d572328a5e8f 100644
--- a/pkgs/by-name/le/level-zero/package.nix
+++ b/pkgs/by-name/le/level-zero/package.nix
@@ -49,6 +49,9 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/oneapi-src/level-zero/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.ziguana ];
+    maintainers = with lib.maintainers; [
+      ziguana
+      recutita
+    ];
   };
 })
