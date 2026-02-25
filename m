From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sd: 1.0.0 -> 1.1.0
Date: Wed, 25 Feb 2026 21:02:00 +0000
Message-ID: <494152.patch.a7c5d0a0953c@nixpkgs.nixlore.dev>
In-Reply-To: <494152@nixpkgs.nixlore.dev>
References: <494152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494152/commits/a7c5d0a0953c4752db115be63c3bd4c175b8f559
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/chmln/sd/releases/tag/v1.1.0
Diff: https://github.com/chmln/sd/compare/v1.0.0...v1.1.0
---
 pkgs/by-name/sd/sd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/sd/package.nix b/pkgs/by-name/sd/sd/package.nix
index ae1ed8ccc515..4fa27641f1f0 100644
--- a/pkgs/by-name/sd/sd/package.nix
+++ b/pkgs/by-name/sd/sd/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sd";
-  version = "1.0.0";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "chmln";
     repo = "sd";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-hC4VKEgrAVuqOX7b24XhtrxrnJW5kmlX4E6QbY9H8OA=";
+    hash = "sha256-HK53+1oH3EJm4Tg6BhLtG575FlBREb0OCetIQuCsBNc=";
   };
 
-  cargoHash = "sha256-KbEw09tTsUl9BLQsL7lW4VQq6D9E4lBiZf3Jrthst2Y=";
+  cargoHash = "sha256-iOCIX7hq8RqRihVQrVoU2qCTSziuJePxsexkDSCZS9c=";
 
   nativeBuildInputs = [ installShellFiles ];
 
