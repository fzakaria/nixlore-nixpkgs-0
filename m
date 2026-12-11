From: "Coca" <me@coca.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rescrobbled: add coca to maintainers
Date: Fri, 11 Dec 2026 02:48:09 +0000
Message-ID: <600598.patch.f23740c5f349@nixpkgs.nixlore.dev>
In-Reply-To: <600598@nixpkgs.nixlore.dev>
References: <600598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600598/commits/f23740c5f349e1cbc3787a949b7f11d7848da3cd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e6d9a898f44fb97854490a153fe37c63099cdfc7)
---
 pkgs/by-name/re/rescrobbled/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/rescrobbled/package.nix b/pkgs/by-name/re/rescrobbled/package.nix
index 08a70e8342a9..3c9495fb8dc9 100644
--- a/pkgs/by-name/re/rescrobbled/package.nix
+++ b/pkgs/by-name/re/rescrobbled/package.nix
@@ -45,6 +45,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     mainProgram = "rescrobbled";
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ negatethis ];
+    maintainers = with lib.maintainers; [
+      negatethis
+      coca
+    ];
   };
 })
