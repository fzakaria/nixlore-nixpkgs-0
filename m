From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/84] s3proxy: update mvnHash after maven package update
Date: Mon, 19 Oct 2026 11:50:34 +0000
Message-ID: <575970.patch.22fe8ee1dde1@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/22fe8ee1dde135cd29970ad338f7641829d76b11
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s3/s3proxy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/s3/s3proxy/package.nix b/pkgs/by-name/s3/s3proxy/package.nix
index 6b76764f01b9..3a7963fac305 100644
--- a/pkgs/by-name/s3/s3proxy/package.nix
+++ b/pkgs/by-name/s3/s3proxy/package.nix
@@ -13,7 +13,7 @@ let
 in
 maven.buildMavenPackage {
   inherit pname version;
-  mvnHash = "sha256-OCFs1Q4NL5heP8AVvkQ+ZdhmPD2SNZMCF2gxjXpbfW4=";
+  mvnHash = "sha256-hcfuLtYWEs1WFCpsM1q+axMlCgi04/McQl6nQBNkqyw=";
 
   src = fetchFromGitHub {
     owner = "gaul";
