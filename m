From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/84] slipstream: update mvnHash after maven package update
Date: Mon, 19 Oct 2026 11:50:29 +0000
Message-ID: <575970.patch.1d32de3a59ca@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/1d32de3a59ca85c45b6331dc48cf30f949c02673
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slipstream/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sl/slipstream/package.nix b/pkgs/by-name/sl/slipstream/package.nix
index c41f97b7d8ec..30682f5b76a4 100644
--- a/pkgs/by-name/sl/slipstream/package.nix
+++ b/pkgs/by-name/sl/slipstream/package.nix
@@ -20,7 +20,7 @@ maven.buildMavenPackage rec {
   };
 
   mvnJdk = jdk;
-  mvnHash = "sha256-PRgzlXEa5PWf2jwpLYKLMxY6RECKvdsGWBPKVNz/bnc=";
+  mvnHash = "sha256-GXpLrb+O9/n4OcqU1g8ELQqJN+4nyXN6raGnnAkvQI4=";
 
   nativeBuildInputs = [ makeWrapper ];
 
