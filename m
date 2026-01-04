From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dependency-track: fix fetchedMavenDeps hash
Date: Sun, 04 Jan 2026 10:06:40 +0000
Message-ID: <476809.patch.8ef1a3e02300@nixpkgs.nixlore.dev>
In-Reply-To: <476809@nixpkgs.nixlore.dev>
References: <476809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476809/commits/8ef1a3e02300f4f01a8660e4745f38f90fc45946
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sha256-HZK/o/RMbMj7OUfucizO5/LpJhwNhHfwbyvUOcO13dA= -> sha256-Y4imt+eB9KrLN6f1X5CqYoj0FiGU/6ST79R5tK4rWw4=

(cherry picked from commit 6fbf41857b7e8eacda0bad4dcfe380c39666538f)
---
 pkgs/by-name/de/dependency-track/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/dependency-track/package.nix b/pkgs/by-name/de/dependency-track/package.nix
index c6bafecd78fa..5b6596206277 100644
--- a/pkgs/by-name/de/dependency-track/package.nix
+++ b/pkgs/by-name/de/dependency-track/package.nix
@@ -65,7 +65,7 @@ maven.buildMavenPackage rec {
   '';
 
   mvnJdk = jre_headless;
-  mvnHash = "sha256-HZK/o/RMbMj7OUfucizO5/LpJhwNhHfwbyvUOcO13dA=";
+  mvnHash = "sha256-Y4imt+eB9KrLN6f1X5CqYoj0FiGU/6ST79R5tK4rWw4=";
   manualMvnArtifacts = [ "com.coderplus.maven.plugins:copy-rename-maven-plugin:1.0.1" ];
   buildOffline = true;
 
