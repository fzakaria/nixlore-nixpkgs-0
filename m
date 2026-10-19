From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/84] jaxodraw: update mvnHash after maven package update
Date: Mon, 19 Oct 2026 11:49:51 +0000
Message-ID: <575970.patch.a6716041817d@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/a6716041817db9ecd201db709d01d3ff866eeacf
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jaxodraw/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ja/jaxodraw/package.nix b/pkgs/by-name/ja/jaxodraw/package.nix
index 4f4b9b864ab4..150fd2e8170b 100644
--- a/pkgs/by-name/ja/jaxodraw/package.nix
+++ b/pkgs/by-name/ja/jaxodraw/package.nix
@@ -31,7 +31,7 @@ maven.buildMavenPackage {
 
   mvnJdk = jdk;
   mvnParameters = "-PskipTests"; # Tests fail
-  mvnHash = "sha256-QfMyiz0zWFi3kUwH8pcgu7FiXleP/KO111avs1WWWG0=";
+  mvnHash = "sha256-E2DRl3GZLc0PB6EzW4trk8pZilhJhinX8jXw8Z1oXbk=";
 
   nativeBuildInputs = [
     makeWrapper
