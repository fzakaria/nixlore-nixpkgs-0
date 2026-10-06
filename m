From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] riffle: fix meta.changelog
Date: Tue, 06 Oct 2026 15:46:25 +0000
Message-ID: <570928.patch.fc03ecddaf64@nixpkgs.nixlore.dev>
In-Reply-To: <570928@nixpkgs.nixlore.dev>
References: <570928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570928/commits/fc03ecddaf6451de02bd7b43b6ea5fe815ed2e71
X-GitHub-Login: Naved124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/riffle/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ri/riffle/package.nix b/pkgs/by-name/ri/riffle/package.nix
index c7f3d504589a..c4c3bce8e816 100644
--- a/pkgs/by-name/ri/riffle/package.nix
+++ b/pkgs/by-name/ri/riffle/package.nix
@@ -53,7 +53,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   meta = {
     description = "Desktop app for studying HTML and React flashcard decks with quizzes and progress tracking";
     homepage = "https://github.com/Naved124/riffle";
-    changelog = "https://github.com/Naved124/riffle/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/Naved124/riffle/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.unfreeRedistributable;
     maintainers = with lib.maintainers; [ naved124 ];
     mainProgram = "flashcard-viewer";
