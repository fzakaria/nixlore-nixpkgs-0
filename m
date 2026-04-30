From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/53] fsautocomplete: update GitHub owner name
Date: Thu, 30 Apr 2026 00:12:36 +0000
Message-ID: <514908.patch.f3b2ed30847f@nixpkgs.nixlore.dev>
In-Reply-To: <514908@nixpkgs.nixlore.dev>
References: <514908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514908/commits/f3b2ed30847f8b81d2f8d4c6eba7de88a768fd68
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fsautocomplete/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fs/fsautocomplete/package.nix b/pkgs/by-name/fs/fsautocomplete/package.nix
index 5544a6998756..a41c089a6a5a 100644
--- a/pkgs/by-name/fs/fsautocomplete/package.nix
+++ b/pkgs/by-name/fs/fsautocomplete/package.nix
@@ -12,7 +12,7 @@ buildDotnetModule (finalAttrs: {
   version = "0.83.0";
 
   src = fetchFromGitHub {
-    owner = "fsharp";
+    owner = "ionide";
     repo = "FsAutoComplete";
     tag = "v${finalAttrs.version}";
     hash = "sha256-1WK6vb/UfqnF5KlwrjmGTPeAnEgwPswcYweeotB6j00=";
@@ -43,8 +43,8 @@ buildDotnetModule (finalAttrs: {
   meta = {
     description = "Backend service for rich editing or intellisense features for editors";
     mainProgram = "fsautocomplete";
-    homepage = "https://github.com/fsharp/FsAutoComplete";
-    changelog = "https://github.com/fsharp/FsAutoComplete/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/ionide/FsAutoComplete";
+    changelog = "https://github.com/ionide/FsAutoComplete/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
