From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/84] openapi-generator-cli: update mvnHash after maven package update
Date: Mon, 19 Oct 2026 11:50:23 +0000
Message-ID: <575970.patch.16a106c52607@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/16a106c526071224c056ff734c828ef1a9611841
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openapi-generator-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openapi-generator-cli/package.nix b/pkgs/by-name/op/openapi-generator-cli/package.nix
index d18fe7f61286..d5b1ed3991e4 100644
--- a/pkgs/by-name/op/openapi-generator-cli/package.nix
+++ b/pkgs/by-name/op/openapi-generator-cli/package.nix
@@ -52,7 +52,7 @@ let
       })
     ];
 
-    mvnHash = "sha256-YePEx215CgQZucTzBzqaL6neiyvwowyGojRmWtU+yB0=";
+    mvnHash = "sha256-E9nNtv/g4HI1hAnUbXQYxnYaWsS5jNdrx8Vy7cU6KxE=";
     mvnParameters = "-Duser.home=$TMPDIR";
     doCheck = false;
 
