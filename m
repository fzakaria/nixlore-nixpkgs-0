From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] secrethound: add changelog to meta
Date: Thu, 09 Apr 2026 13:33:34 +0000
Message-ID: <508330.patch.aaec4c2dad11@nixpkgs.nixlore.dev>
In-Reply-To: <508330@nixpkgs.nixlore.dev>
References: <508330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508330/commits/aaec4c2dad11247694f0ab41913c89e7eaf6ddf5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update meta
---
 pkgs/by-name/se/secrethound/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/secrethound/package.nix b/pkgs/by-name/se/secrethound/package.nix
index e836371ac04c..1e90e726faf2 100644
--- a/pkgs/by-name/se/secrethound/package.nix
+++ b/pkgs/by-name/se/secrethound/package.nix
@@ -11,7 +11,7 @@ buildGoModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "rafabd1";
     repo = "SecretHound";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ca0AwD1oFBB8F2J4gLMtaDssacczugAkkSYdBTvT4VQ=";
   };
 
@@ -23,8 +23,9 @@ buildGoModule (finalAttrs: {
   ];
 
   meta = {
-    description = "A powerful CLI tool designed to find secrets in JavaScript files, web pages, and other text sources.";
+    description = "CLI tool designed to find secrets in JavaScript files, web pages, and other text sources";
     homepage = "https://github.com/rafabd1/SecretHound";
+    changelog = "https://github.com/rafabd1/SecretHound/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.michaelBelsanti ];
     mainProgram = "secrethound";
