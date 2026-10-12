From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] whisparr_3: replace nodejs with nodejs-slim
Date: Mon, 12 Oct 2026 01:21:05 +0000
Message-ID: <573041.patch.332c9cb3cbb0@nixpkgs.nixlore.dev>
In-Reply-To: <573041@nixpkgs.nixlore.dev>
References: <573041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573041/commits/332c9cb3cbb07837b408b4103828dd9a47d278f6
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisparr_3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whisparr_3/package.nix b/pkgs/by-name/wh/whisparr_3/package.nix
index ccb4b23820a6..3377e59270fc 100644
--- a/pkgs/by-name/wh/whisparr_3/package.nix
+++ b/pkgs/by-name/wh/whisparr_3/package.nix
@@ -6,7 +6,7 @@
   lib,
   nix-update-script,
   nixosTests,
-  nodejs_24,
+  nodejs-slim_24,
   servarr-ffmpeg,
   stdenvNoCC,
   withFFmpeg ? true,
@@ -102,7 +102,7 @@ buildDotnetModule (finalAttrs: {
       strictDeps = true;
 
       nativeBuildInputs = [
-        nodejs_24
+        nodejs-slim_24
         yarnBuildHook
         yarnConfigHook
       ];
