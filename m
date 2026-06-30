From: "Muhammad Talal Anwar" <noreply@talal.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] remnote: add talal to maintainers
Date: Tue, 30 Jun 2026 20:31:00 +0000
Message-ID: <537180.patch.69a0dc9488c7@nixpkgs.nixlore.dev>
In-Reply-To: <537180@nixpkgs.nixlore.dev>
References: <537180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537180/commits/69a0dc9488c7b8b1e3cf21c85271ddcf0d927903
X-GitHub-Login: talal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remnote/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/remnote/package.nix b/pkgs/by-name/re/remnote/package.nix
index 3a4a14c94c40..c4cf418d8a6b 100644
--- a/pkgs/by-name/re/remnote/package.nix
+++ b/pkgs/by-name/re/remnote/package.nix
@@ -39,7 +39,7 @@ appimageTools.wrapType2 {
   meta = {
     description = "Note-taking application focused on learning and productivity";
     homepage = "https://remnote.com/";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ talal ];
     license = lib.licenses.unfree;
     platforms = [ "x86_64-linux" ];
     mainProgram = "remnote";
