From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] context-mode: use installAgentSkills hook
Date: Wed, 23 Sep 2026 01:42:52 +0000
Message-ID: <566062.patch.3b7253364754@nixpkgs.nixlore.dev>
In-Reply-To: <566062@nixpkgs.nixlore.dev>
References: <566062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566062/commits/3b7253364754a47de29d6bfe044be033fd72b6cd
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/co/context-mode/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/context-mode/package.nix b/pkgs/by-name/co/context-mode/package.nix
index dc6fa3c0203c..7f0c6e1947e8 100644
--- a/pkgs/by-name/co/context-mode/package.nix
+++ b/pkgs/by-name/co/context-mode/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   bun,
   makeWrapper,
+  installAgentSkills,
   nix-update-script,
 }:
 
@@ -23,6 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     makeWrapper
+    installAgentSkills
   ];
 
   dontBuild = true;
