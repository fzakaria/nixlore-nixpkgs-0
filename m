From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/53] amfora: update GitHub owner name
Date: Thu, 30 Apr 2026 00:12:15 +0000
Message-ID: <514908.patch.a1e8e9a9e054@nixpkgs.nixlore.dev>
In-Reply-To: <514908@nixpkgs.nixlore.dev>
References: <514908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514908/commits/a1e8e9a9e05406fbca4c47eca0f1fef1e7355fa7
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amfora/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/am/amfora/package.nix b/pkgs/by-name/am/amfora/package.nix
index 9b9c99778e3c..6733bff81d39 100644
--- a/pkgs/by-name/am/amfora/package.nix
+++ b/pkgs/by-name/am/amfora/package.nix
@@ -10,7 +10,7 @@ buildGoModule (finalAttrs: {
   version = "1.11.0";
 
   src = fetchFromGitHub {
-    owner = "makeworld-the-better-one";
+    owner = "makew0rld";
     repo = "amfora";
     tag = "v${finalAttrs.version}";
     hash = "sha256-6nY/wVqhSm+ZLA8ktrgmxoYiHK1r96aNbSf8+1YMXf8=";
@@ -26,9 +26,9 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Fancy terminal browser for the Gemini protocol";
     mainProgram = "amfora";
-    homepage = "https://github.com/makeworld-the-better-one/amfora";
+    homepage = "https://github.com/makew0rld/amfora";
     license = with lib.licenses; [ gpl3 ];
     maintainers = with lib.maintainers; [ deifactor ];
-    changelog = "https://github.com/makeworld-the-better-one/amfora/blob/v${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/makew0rld/amfora/blob/v${finalAttrs.version}/CHANGELOG.md";
   };
 })
