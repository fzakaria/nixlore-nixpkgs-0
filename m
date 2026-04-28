From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/42] github-desktop: update changelog
Date: Tue, 28 Apr 2026 22:01:07 +0000
Message-ID: <514568.patch.63ee6a153411@nixpkgs.nixlore.dev>
In-Reply-To: <514568@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568/commits/63ee6a1534116540a8c4266f89a2acca7b57821c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/github-desktop/package.nix b/pkgs/by-name/gi/github-desktop/package.nix
index d63484b3d085..3081056cb3dc 100644
--- a/pkgs/by-name/gi/github-desktop/package.nix
+++ b/pkgs/by-name/gi/github-desktop/package.nix
@@ -197,7 +197,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "GUI for managing Git and GitHub";
     homepage = "https://desktop.github.com";
-    changelog = "https://desktop.github.com/release-notes";
+    changelog = "https://desktop.github.com/release-notes/";
     downloadPage = "https://desktop.github.com/download";
     license = lib.licenses.mit;
     mainProgram = "github-desktop";
