From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kdePackages.k3b: add /run/wrappers/bin to the PATH
Date: Thu, 10 Sep 2026 17:43:30 +0000
Message-ID: <561962.patch.1ddf6a84ebf0@nixpkgs.nixlore.dev>
In-Reply-To: <561962@nixpkgs.nixlore.dev>
References: <561962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561962/commits/1ddf6a84ebf013a2a3d42c389a7b4c6befc3ee6e
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/k3b/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/kde/gear/k3b/default.nix b/pkgs/kde/gear/k3b/default.nix
index 06b4630863f1..35375253a8d1 100644
--- a/pkgs/kde/gear/k3b/default.nix
+++ b/pkgs/kde/gear/k3b/default.nix
@@ -42,7 +42,7 @@ mkKdeDerivation {
   ];
 
   qtWrapperArgs = [
-    "--prefix PATH : ${
+    "--prefix PATH : /run/wrappers/bin:${
       lib.makeBinPath [
         cdrdao
         cdrtools
