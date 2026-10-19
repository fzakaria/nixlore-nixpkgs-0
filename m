From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/84] jsign: update mvnHash after maven package update
Date: Mon, 19 Oct 2026 11:49:59 +0000
Message-ID: <575970.patch.79274e31ac4c@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/79274e31ac4c08e5befa3c43678ee7a37efb5123
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jsign/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/js/jsign/package.nix b/pkgs/by-name/js/jsign/package.nix
index f12100177111..fa3dffe7303d 100644
--- a/pkgs/by-name/js/jsign/package.nix
+++ b/pkgs/by-name/js/jsign/package.nix
@@ -27,7 +27,7 @@ maven.buildMavenPackage rec {
     hash = "sha256-Eg23jy5K4F8pL0qqt7Ut/9NOXR9UfnQD7S7qtX9vAjk=";
   };
 
-  mvnHash = "sha256-zxlwb2id8yAw/yxTjD6jyAkPJx9IazrPQYGacQGLEK8=";
+  mvnHash = "sha256-51K3IuKiyJOK85/9MeYvFdbDsGr+XUObmYooTjJjSAE=";
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
