From: "mdarocha" <git@mdarocha.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fable: fix changelog link
Date: Sun, 27 Sep 2026 14:33:43 +0000
Message-ID: <567523.patch.cb8ead5730e1@nixpkgs.nixlore.dev>
In-Reply-To: <567523@nixpkgs.nixlore.dev>
References: <567523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567523/commits/cb8ead5730e112cb72b16909fa6b6dca6bfde5b3
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fable/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fable/package.nix b/pkgs/by-name/fa/fable/package.nix
index 47ba77aba3ce..0eedba44c840 100644
--- a/pkgs/by-name/fa/fable/package.nix
+++ b/pkgs/by-name/fa/fable/package.nix
@@ -24,8 +24,8 @@ buildDotnetGlobalTool (finalAttrs: {
   meta = {
     description = "F# to JavaScript compiler";
     mainProgram = "fable";
-    homepage = "https://github.com/fable-compiler/fable";
-    changelog = "https://github.com/fable-compiler/fable/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/fable-compiler/Fable";
+    changelog = "https://github.com/fable-compiler/Fable/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [
