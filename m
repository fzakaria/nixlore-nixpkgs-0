From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/84] lizzieyzy: update mvnHash after maven package update
Date: Mon, 19 Oct 2026 11:50:10 +0000
Message-ID: <575970.patch.3274d9f6270e@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/3274d9f6270ec82b34890a6d5b0a511beecc4a72
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lizzieyzy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lizzieyzy/package.nix b/pkgs/by-name/li/lizzieyzy/package.nix
index 6b3cfc3a8976..366dac15da2e 100644
--- a/pkgs/by-name/li/lizzieyzy/package.nix
+++ b/pkgs/by-name/li/lizzieyzy/package.nix
@@ -17,7 +17,7 @@ maven.buildMavenPackage (finalAttrs: {
     hash = "sha256-CVRJww1wNO9Ofpq7tu1SpcNL0c4WryhbMeLr2vH6IjQ=";
   };
 
-  mvnHash = "sha256-07i0HLG00utWEpOF6F1g3pK0yN0QSzZo5ZNBbQgfuPY=";
+  mvnHash = "sha256-jYUuPDox1aQrSWNdfOElPbYr59o31wefjfDivU5zwKc=";
 
   nativeBuildInputs = [
     maven
