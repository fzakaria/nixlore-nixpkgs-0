From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.mushroom: 5.0.8 -> 5.0.9
Date: Thu, 01 Jan 2026 21:25:56 +0000
Message-ID: <476032.patch.be4c707832a9@nixpkgs.nixlore.dev>
In-Reply-To: <476032@nixpkgs.nixlore.dev>
References: <476032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476032/commits/be4c707832a9b2925c34c01c4c64f95666bf1140
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/piitaya/lovelace-mushroom/releases/tag/v5.0.9
---
 .../custom-lovelace-modules/mushroom/package.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/mushroom/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/mushroom/package.nix
index ec721d61d8c2..2af9cbdabe97 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/mushroom/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/mushroom/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "mushroom";
-  version = "5.0.8";
+  version = "5.0.9";
 
   src = fetchFromGitHub {
     owner = "piitaya";
     repo = "lovelace-mushroom";
     rev = "v${version}";
-    hash = "sha256-27V00FxVt9+L8En2ssOBtjxbXxoER9GHk7vGH/acN3c=";
+    hash = "sha256-E2JHURCRAupP1cKPMA99cBkWnXjDu6uow4hJosqfeHs=";
   };
 
-  npmDepsHash = "sha256-48eZbWO7pvKFocqI1gXcBKwuGuqINPh5KwaVZbna1K4=";
+  npmDepsHash = "sha256-FtliQ+J5vIIw/TS7FyBTp3Qdu7R5ul9YoS5RO8JiC6g=";
 
   installPhase = ''
     runHook preInstall
