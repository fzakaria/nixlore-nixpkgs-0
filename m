From: "qskkk" <durand.romain.rd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] feat(git-fleet): add maintainer
Date: Tue, 10 Feb 2026 16:42:16 +0000
Message-ID: <489137.patch.b5e5a7d1ba77@nixpkgs.nixlore.dev>
In-Reply-To: <489137@nixpkgs.nixlore.dev>
References: <489137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489137/commits/b5e5a7d1ba771940d1740135dd781d0af3f68c43
X-GitHub-Login: qskkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-fleet/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-fleet/package.nix b/pkgs/by-name/gi/git-fleet/package.nix
index 67b952ef6110..a14505b12138 100644
--- a/pkgs/by-name/gi/git-fleet/package.nix
+++ b/pkgs/by-name/gi/git-fleet/package.nix
@@ -107,7 +107,7 @@ stdenv.mkDerivation (
       homepage = "https://github.com/qskkk/git-fleet";
       changelog = "https://github.com/qskkk/git-fleet/releases/tag/v${finalAttrs.version}";
       license = lib.licenses.gpl3Only;
-      maintainers = with lib.maintainers; [ ]; # Add your maintainer name here
+      maintainers = with lib.maintainers; [ qskkk ];
       mainProgram = "gf";
       platforms = [
         "x86_64-linux"
