From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tabula-java: fix fetchedMavenDeps hash
Date: Wed, 31 Dec 2025 15:18:46 +0000
Message-ID: <475629.patch.43e72c4e90fd@nixpkgs.nixlore.dev>
In-Reply-To: <475629@nixpkgs.nixlore.dev>
References: <475629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475629/commits/43e72c4e90fd354336a9e91c68afd6fcade71d6a
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sha256-CXJm9YlYsYViChFcH9e2P9pxK0q/tLWODOzZPXZ8hK0= -> sha256-YD8toy45PqeXXTvRv9ww8QeJfqG1nNz0q63AMgZayy4=
---
 pkgs/by-name/ta/tabula-java/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tabula-java/package.nix b/pkgs/by-name/ta/tabula-java/package.nix
index 7bac5951d1d7..9766a3334bf2 100644
--- a/pkgs/by-name/ta/tabula-java/package.nix
+++ b/pkgs/by-name/ta/tabula-java/package.nix
@@ -17,7 +17,7 @@ maven.buildMavenPackage rec {
     hash = "sha256-lg8/diyGhfkUU0w7PEOlxb1WNpJZVDDllxMMsTIU/Cw=";
   };
 
-  mvnHash = "sha256-CXJm9YlYsYViChFcH9e2P9pxK0q/tLWODOzZPXZ8hK0=";
+  mvnHash = "sha256-YD8toy45PqeXXTvRv9ww8QeJfqG1nNz0q63AMgZayy4=";
   mvnParameters = "compile assembly:single -Dmaven.test.skip=true";
 
   nativeBuildInputs = [ makeWrapper ];
