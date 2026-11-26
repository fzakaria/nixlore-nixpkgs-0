From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jenkins: 2.580.2 -> 2.580.3
Date: Thu, 26 Nov 2026 01:25:06 +0000
Message-ID: <593381.patch.395c6a58336f@nixpkgs.nixlore.dev>
In-Reply-To: <593381@nixpkgs.nixlore.dev>
References: <593381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593381/commits/395c6a58336fdb53f34695df50b167ec64b0f793
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.jenkins.io/changelog-stable/#v2.580.3

Signed-off-by: Felix Singer <felixsinger@posteo.net>
(cherry picked from commit 3a63040cf40bb477dd125b8331f3c69191657140)
---
 pkgs/by-name/je/jenkins/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/je/jenkins/package.nix b/pkgs/by-name/je/jenkins/package.nix
index f4975210c591..d2344d6eab74 100644
--- a/pkgs/by-name/je/jenkins/package.nix
+++ b/pkgs/by-name/je/jenkins/package.nix
@@ -18,14 +18,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "jenkins";
-  version = "2.580.2";
+  version = "2.580.3";
 
   strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchurl {
     url = "https://get.jenkins.io/war-stable/${finalAttrs.version}/jenkins.war";
-    hash = "sha256-2YAy0kAcVAo1YTqC7TWJIfzzFm1ebqqvYKeUGEW+MlE=";
+    hash = "sha256-OfadvUHXiwUBg2hPgeLrWBvwMu0cUp5dj6iIS1/QYuI=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
