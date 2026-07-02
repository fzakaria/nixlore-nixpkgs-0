From: "Muhammad Talal Anwar" <noreply@talal.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] remnote: add changelog to meta
Date: Thu, 02 Jul 2026 18:59:46 +0000
Message-ID: <537909.patch.95f204dd144e@nixpkgs.nixlore.dev>
In-Reply-To: <537909@nixpkgs.nixlore.dev>
References: <537909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537909/commits/95f204dd144ef3ab9cf44b9a7cf77b6aecd5340b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 736380d96edeaaa44d273dceea14a5c54f31af8b)
---
 pkgs/by-name/re/remnote/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/re/remnote/package.nix b/pkgs/by-name/re/remnote/package.nix
index c4cf418d8a6b..fbfded978243 100644
--- a/pkgs/by-name/re/remnote/package.nix
+++ b/pkgs/by-name/re/remnote/package.nix
@@ -39,6 +39,7 @@ appimageTools.wrapType2 {
   meta = {
     description = "Note-taking application focused on learning and productivity";
     homepage = "https://remnote.com/";
+    changelog = "https://feedback.remnote.com/changelog";
     maintainers = with lib.maintainers; [ talal ];
     license = lib.licenses.unfree;
     platforms = [ "x86_64-linux" ];
