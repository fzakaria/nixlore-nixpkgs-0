From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tika: fix fetchedMavenDeps hash
Date: Wed, 31 Dec 2025 14:42:35 +0000
Message-ID: <475620.patch.32092cb5867b@nixpkgs.nixlore.dev>
In-Reply-To: <475620@nixpkgs.nixlore.dev>
References: <475620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475620/commits/32092cb5867b36da47d02dc871fec9138256f05c
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sha256-ZlGOxVXU63AKzfWeOLGPa2l8v+Rv8Bzr4H/Er62cxk8= -> sha256-KplVoVM7KpOE/xFxcnW6QCGFOKLYlc6xehBuZBk7J6s=
---
 pkgs/by-name/ti/tika/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/tika/package.nix b/pkgs/by-name/ti/tika/package.nix
index 6e152c46bc06..bd13805620e7 100644
--- a/pkgs/by-name/ti/tika/package.nix
+++ b/pkgs/by-name/ti/tika/package.nix
@@ -17,7 +17,7 @@
 
 let
   mvnDepsHashes = {
-    "x86_64-linux" = "sha256-ZlGOxVXU63AKzfWeOLGPa2l8v+Rv8Bzr4H/Er62cxk8=";
+    "x86_64-linux" = "sha256-KplVoVM7KpOE/xFxcnW6QCGFOKLYlc6xehBuZBk7J6s=";
     "aarch64-linux" = "sha256-CrOYBEnp8cVpdF2PrpGQjmdYH8ZKupm9Jf1LVyNoObk=";
     "x86_64-darwin" = "sha256-D1QkCTYep9RbNUaZPrnbgkR94cvQkX3xxxUxwyLIqx8=";
     "aarch64-darwin" = "sha256-zvvko6wSJoc2cgMLl7XVmypq0vVTirrIpJiEdypPlrU=";
