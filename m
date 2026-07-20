From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-crypt: change license from gpl3 to gpl3Plus
Date: Mon, 20 Jul 2026 07:28:59 +0000
Message-ID: <543738.patch.a6c310211eb6@nixpkgs.nixlore.dev>
In-Reply-To: <543738@nixpkgs.nixlore.dev>
References: <543738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543738/commits/a6c310211eb68f9165786d81bc338c56ec809acb
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-crypt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-crypt/package.nix b/pkgs/by-name/gi/git-crypt/package.nix
index aeb5635f37a4..8f6eb5bb0ab2 100644
--- a/pkgs/by-name/gi/git-crypt/package.nix
+++ b/pkgs/by-name/gi/git-crypt/package.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
       entire repository.
     '';
     downloadPage = "https://github.com/AGWA/git-crypt/releases";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ dochang ];
     platforms = lib.platforms.unix;
     mainProgram = "git-crypt";
