From: "Louis Orleans" <louis@orleans.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-fork: point fork binary symlink to fork_cli
Date: Tue, 21 Apr 2026 21:48:57 +0000
Message-ID: <512203.patch.dd0dd7c7119a@nixpkgs.nixlore.dev>
In-Reply-To: <512203@nixpkgs.nixlore.dev>
References: <512203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512203/commits/dd0dd7c7119a6cba79ba343ba7618a5eead77014
X-GitHub-Login: dudeofawesome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-fork/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-fork/package.nix b/pkgs/by-name/gi/git-fork/package.nix
index c52162dc663e..e130c278cc4a 100644
--- a/pkgs/by-name/gi/git-fork/package.nix
+++ b/pkgs/by-name/gi/git-fork/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p "$out/"{bin,Applications}
     mv Fork.app "$out/Applications/"
-    ln -s "$out/Applications/Fork.app/Contents/MacOS/Fork" "$out/bin/fork"
+    ln -s "$out/Applications/Fork.app/Contents/Resources/fork_cli" "$out/bin/fork"
 
     runHook postInstall
   '';
