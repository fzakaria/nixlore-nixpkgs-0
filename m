From: "gabrielzschmitz" <gabrielzschmitz@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tomato-c: add gabrielzschmitz to maintainers list
Date: Sat, 07 Nov 2026 20:01:56 +0000
Message-ID: <584666.patch.1b7c66e7f47f@nixpkgs.nixlore.dev>
In-Reply-To: <584666@nixpkgs.nixlore.dev>
References: <584666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584666/commits/1b7c66e7f47f9fa7cd4db018829b8cfd348bbc74
X-GitHub-Login: gabrielzschmitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tomato-c/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/tomato-c/package.nix b/pkgs/by-name/to/tomato-c/package.nix
index 8d6f971d2470..e31b79be85bb 100644
--- a/pkgs/by-name/to/tomato-c/package.nix
+++ b/pkgs/by-name/to/tomato-c/package.nix
@@ -84,7 +84,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Terminal-based pomodoro timer written in pure C";
     changelog = "https://github.com/gabrielzschmitz/Tomato.C/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ _3JlOy-PYCCKUi ];
+    maintainers = with lib.maintainers; [
+      _3JlOy-PYCCKUi
+      gabrielzschmitz
+    ];
     mainProgram = "tomato";
     platforms = lib.platforms.unix;
   };
