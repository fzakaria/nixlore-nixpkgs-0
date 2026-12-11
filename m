From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etherpad-lite: 3.3.24 -> 3.3.25
Date: Fri, 11 Dec 2026 04:08:01 +0000
Message-ID: <600615.patch.6516df52500f@nixpkgs.nixlore.dev>
In-Reply-To: <600615@nixpkgs.nixlore.dev>
References: <600615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600615/commits/6516df52500f710ded8207b8d8079813a68f695f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etherpad-lite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/et/etherpad-lite/package.nix b/pkgs/by-name/et/etherpad-lite/package.nix
index e51bacb7f0bb..f252248459ee 100644
--- a/pkgs/by-name/et/etherpad-lite/package.nix
+++ b/pkgs/by-name/et/etherpad-lite/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "etherpad-lite";
-  version = "3.3.24";
+  version = "3.3.25";
 
   src = fetchFromGitHub {
     owner = "ether";
     repo = "etherpad";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j/rIRxG3zyIvFxKSR/6A3nnZgPJqtI5pl/KfOMPlOlc=";
+    hash = "sha256-VDRzSEuKCqL7eFWFzOhPEtSD0lrwMYPi/JO4Hao7jro=";
   };
 
   patches = [
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_12;
     fetcherVersion = 5;
-    hash = "sha256-Rq4CzuFN7esekOyhD+JMhjyI6+ufW/BbaDbQdDpCrjk=";
+    hash = "sha256-rP0CwaUetRhw6Eel74xlv0c2wDf1wuEFyomPIbMjzxU=";
   };
 
   nativeBuildInputs = [
