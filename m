From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/84] gephi: update mvnHash after maven package update
Date: Mon, 19 Oct 2026 11:50:08 +0000
Message-ID: <575970.patch.795d4304c663@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/795d4304c663a0b52443e9ede93f31e306d5ec5b
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gephi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ge/gephi/package.nix b/pkgs/by-name/ge/gephi/package.nix
index ef3cc8bae367..3a8a99662165 100644
--- a/pkgs/by-name/ge/gephi/package.nix
+++ b/pkgs/by-name/ge/gephi/package.nix
@@ -18,7 +18,7 @@ maven.buildMavenPackage rec {
   };
 
   mvnJdk = jdk11;
-  mvnHash = "sha256-/2/Yb26Ry0NHQQ3j0LXnjwC0wQqJiztvTgWixyMJqvg=";
+  mvnHash = "sha256-CQv1WLxCkNR5iotb2d1h+X8aQZDUm4msiaY99Ujk3jM=";
 
   nativeBuildInputs = [ jdk11 ];
 
