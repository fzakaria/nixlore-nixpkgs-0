From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libkate: remove extra slash from src.domain
Date: Fri, 05 Dec 2025 19:53:52 +0000
Message-ID: <468212.patch.ac3547856b51@nixpkgs.nixlore.dev>
In-Reply-To: <468212@nixpkgs.nixlore.dev>
References: <468212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468212/commits/ac3547856b5106e2fa175a2e190c87d5a6e75f78
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks refetching with options like config.fetchedSourceNameDefault
---
 pkgs/by-name/li/libkate/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libkate/package.nix b/pkgs/by-name/li/libkate/package.nix
index 553ba6e89ce3..dc076dec0843 100644
--- a/pkgs/by-name/li/libkate/package.nix
+++ b/pkgs/by-name/li/libkate/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.4.3";
 
   src = fetchFromGitLab {
-    domain = "gitlab.xiph.org/";
+    domain = "gitlab.xiph.org";
     owner = "xiph";
     repo = "kate";
     tag = "kate-${finalAttrs.version}";
