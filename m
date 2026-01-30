From: "Jo" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] altair: update github owner
Date: Fri, 30 Jan 2026 06:18:47 +0000
Message-ID: <485243.patch.c1d6123460be@nixpkgs.nixlore.dev>
In-Reply-To: <485243@nixpkgs.nixlore.dev>
References: <485243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485243/commits/c1d6123460beffba5a595012152ede730a8bac97
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got moved into a github org
---
 pkgs/by-name/al/altair/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/altair/package.nix b/pkgs/by-name/al/altair/package.nix
index 6f46cf3feabd..e4059055cbeb 100644
--- a/pkgs/by-name/al/altair/package.nix
+++ b/pkgs/by-name/al/altair/package.nix
@@ -10,7 +10,7 @@ let
   version = "8.5.0";
 
   src = fetchurl {
-    url = "https://github.com/imolorhe/altair/releases/download/v${version}/altair_${version}_x86_64_linux.AppImage";
+    url = "https://github.com/altair-graphql/altair/releases/download/v${version}/altair_${version}_x86_64_linux.AppImage";
     sha256 = "sha256-ImcnV+Z1J+6wGs3HmlCpXmLb/BbyEcunY+IZ2cbD8Ns=";
   };
 
@@ -34,7 +34,7 @@ appimageTools.wrapType2 {
   meta = {
     description = "Feature-rich GraphQL Client IDE";
     mainProgram = "altair";
-    homepage = "https://github.com/imolorhe/altair";
+    homepage = "https://github.com/altair-graphql/altair";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ evalexpr ];
     platforms = [ "x86_64-linux" ];
