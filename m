From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jenkins: Add Felix Singer as a maintainer
Date: Sat, 13 Dec 2025 00:19:44 +0000
Message-ID: <470304.patch.c004f7ae1558@nixpkgs.nixlore.dev>
In-Reply-To: <470304@nixpkgs.nixlore.dev>
References: <470304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470304/commits/c004f7ae1558b9da55a32b5caf78ffb27d202a59
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
(cherry picked from commit 3fba5aaa2283d121512384133d7ab59b7bab57ac)
---
 pkgs/by-name/je/jenkins/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/je/jenkins/package.nix b/pkgs/by-name/je/jenkins/package.nix
index e13b48274c34..5d44d117db70 100644
--- a/pkgs/by-name/je/jenkins/package.nix
+++ b/pkgs/by-name/je/jenkins/package.nix
@@ -82,6 +82,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       earldouglas
       nequissimus
+      felixsinger
     ];
     changelog = "https://www.jenkins.io/changelog-stable/#v${finalAttrs.version}";
     mainProgram = "jenkins-cli";
